import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:flowdo/models/task.dart';
import 'package:flowdo/providers/defaults_provider.dart';
import 'package:flowdo/providers/locked_countdown_provider.dart';
import 'package:flowdo/providers/notifications_provider.dart';
import 'package:flowdo/providers/session_provider.dart';
import 'package:flowdo/providers/sounds_provider.dart';
import 'package:flowdo/providers/stats_provider.dart';
import 'package:flowdo/services/notification_service.dart';

import 'support/notification_stub.dart';

Task _task({String title = 'Task', int focus = 60, int brk = 30}) =>
    Task(title: title, focusSeconds: focus, breakSeconds: brk);

/// The engine schedules a real `Timer.periodic`, so every container must be
/// disposed. Tests that assert on a live session dispose explicitly.
Future<ProviderContainer> _warmContainer({DateTime Function()? clock}) async {
  final container = ProviderContainer(
    overrides: [if (clock != null) clockProvider.overrideWithValue(clock)],
  );
  // Let both toggles load as disabled before the engine runs, so no test ever
  // reaches the audio or notification plugins through them.
  container.read(soundsEnabledProvider);
  container.read(notificationsEnabledProvider);
  container.read(statsProvider);
  // Constructing the notifier queues a post-frame restore. Run it here, while
  // this notifier is alive, so it can never fire against a disposed one from
  // an earlier test. With no saved session the restore is a no-op.
  container.read(sessionProvider.notifier);
  _pumpFrame();
  await pumpEventQueue();
  return container;
}


/// Fires the post-frame callback the notifier registers to restore a session.
void _pumpFrame() {
  SchedulerBinding.instance
    ..handleBeginFrame(Duration.zero)
    ..handleDrawFrame();
}

String _persistedSession({
  required List<Task> tasks,
  required int secondsRemaining,
  required DateTime savedAt,
  int currentIndex = 0,
  String phase = 'focus',
  bool isRunning = true,
  int cycleSize = 0,
  String origin = '/',
}) =>
    jsonEncode({
      'tasks': tasks.map((t) => t.toJson()).toList(),
      'currentIndex': currentIndex,
      'phase': phase,
      'secondsRemaining': secondsRemaining,
      'isRunning': isRunning,
      'cycleSize': cycleSize,
      'origin': origin,
      'savedAt': savedAt.toIso8601String(),
    });

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    stubNotificationPlugin();
    SharedPreferences.setMockInitialValues({
      'sounds_enabled': false,
      'notifications_enabled': false,
    });
    // Initialises the timezone database that scheduling depends on.
    await NotificationService.init();
  });

  tearDown(clearNotificationStub);

  group('start', () {
    test('opens on the first task in its focus phase', () async {
      final container = await _warmContainer();
      final notifier = container.read(sessionProvider.notifier);

      notifier.start([_task(focus: 120), _task(focus: 90)]);
      final state = container.read(sessionProvider)!;

      expect(state.currentIndex, 0);
      expect(state.phase, SessionPhase.focus);
      expect(state.secondsRemaining, 120);
      expect(state.isRunning, isTrue);
      expect(state.currentTask!.focusSeconds, 120);

      container.dispose();
    });

    test('ignores an empty task list', () async {
      final container = await _warmContainer();
      container.read(sessionProvider.notifier).start([]);

      expect(container.read(sessionProvider), isNull);
      container.dispose();
    });

    test('carries cycleSize and origin onto the state', () async {
      final container = await _warmContainer();
      container.read(sessionProvider.notifier).start(
        [_task(), _task(), _task(), _task()],
        cycleSize: 2,
        origin: '/tasks',
      );

      final state = container.read(sessionProvider)!;
      expect(state.cycleSize, 2);
      expect(state.origin, '/tasks');

      container.dispose();
    });
  });

  // skip() runs the same _advance path the timer takes when a phase expires,
  // so the phase machine is covered without depending on wall-clock time.
  group('phase advance', () {
    test('focus moves into the break when the task has one', () async {
      final container = await _warmContainer();
      final notifier = container.read(sessionProvider.notifier);
      notifier.start([_task(focus: 60, brk: 45)]);

      notifier.skip();
      final state = container.read(sessionProvider)!;

      expect(state.phase, SessionPhase.breakTime);
      expect(state.secondsRemaining, 45);
      expect(state.currentIndex, 0);
      expect(state.isRunning, isTrue);

      container.dispose();
    });

    test('focus skips straight to the next task when there is no break',
        () async {
      final container = await _warmContainer();
      final notifier = container.read(sessionProvider.notifier);
      notifier.start([
        _task(title: 'first', focus: 60, brk: 0),
        _task(title: 'second', focus: 90),
      ]);

      notifier.skip();
      final state = container.read(sessionProvider)!;

      expect(state.phase, SessionPhase.focus);
      expect(state.currentIndex, 1);
      expect(state.currentTask!.title, 'second');
      expect(state.secondsRemaining, 90);

      container.dispose();
    });

    test('a break rolls into the next task', () async {
      final container = await _warmContainer();
      final notifier = container.read(sessionProvider.notifier);
      notifier.start([
        _task(title: 'first', focus: 60, brk: 30),
        _task(title: 'second', focus: 90),
      ]);

      notifier.skip(); // into the break
      notifier.skip(); // into the next task

      final state = container.read(sessionProvider)!;
      expect(state.phase, SessionPhase.focus);
      expect(state.currentIndex, 1);
      expect(state.secondsRemaining, 90);

      container.dispose();
    });

    test('the last break completes the session', () async {
      final container = await _warmContainer();
      final notifier = container.read(sessionProvider.notifier);
      notifier.start([_task(focus: 60, brk: 30)]);

      notifier.skip(); // into the break
      notifier.skip(); // past the last break

      final state = container.read(sessionProvider)!;
      expect(state.phase, SessionPhase.done);
      expect(state.secondsRemaining, 0);
      expect(state.isRunning, isFalse);

      container.dispose();
    });

    test('skip does nothing once the session is done', () async {
      final container = await _warmContainer();
      final notifier = container.read(sessionProvider.notifier);
      notifier.start([_task(focus: 60, brk: 0)]);

      notifier.skip();
      expect(container.read(sessionProvider)!.phase, SessionPhase.done);

      notifier.skip();
      expect(container.read(sessionProvider)!.phase, SessionPhase.done);
      expect(container.read(sessionProvider)!.currentIndex, 0);

      container.dispose();
    });
  });

  // sync() is what the one-second timer calls, so moving the clock and calling
  // it is what waking from the background looks like to the engine.
  group('keeping up with the clock', () {
    late DateTime now;
    setUp(() => now = DateTime(2026, 5, 4, 10));
    void pass(Duration d) => now = now.add(d);

    test('counts down by the clock', () async {
      final container = await _warmContainer(clock: () => now);
      final notifier = container.read(sessionProvider.notifier);
      notifier.start([_task(focus: 300)]);

      pass(const Duration(seconds: 100));
      notifier.sync();

      expect(container.read(sessionProvider)!.secondsRemaining, 200);
      container.dispose();
    });

    test('lands in the right phase after several passed in the background',
        () async {
      final container = await _warmContainer(clock: () => now);
      final notifier = container.read(sessionProvider.notifier);
      notifier.start([
        _task(title: 'first', focus: 1500, brk: 300),
        _task(title: 'second', focus: 1500, brk: 300),
        _task(title: 'third', focus: 1500, brk: 300),
      ]);

      pass(const Duration(minutes: 58)); // 25 + 5 + 25, then 3 into a break
      notifier.sync();

      final state = container.read(sessionProvider)!;
      expect(state.currentTask!.title, 'second');
      expect(state.phase, SessionPhase.breakTime);
      expect(state.secondsRemaining, 120);
      expect(state.focusedSeconds, 3000);
      container.dispose();
    });

    test('pausing stops the clock and resuming picks it up', () async {
      final container = await _warmContainer(clock: () => now);
      final notifier = container.read(sessionProvider.notifier);
      notifier.start([_task(focus: 300)]);

      pass(const Duration(seconds: 60));
      notifier.togglePause();
      pass(const Duration(hours: 1));
      notifier.sync();
      expect(container.read(sessionProvider)!.secondsRemaining, 240);

      notifier.togglePause();
      pass(const Duration(seconds: 40));
      notifier.sync();
      expect(container.read(sessionProvider)!.secondsRemaining, 200);
      container.dispose();
    });

    test('a skipped focus phase counts only the time spent in it', () async {
      final container = await _warmContainer(clock: () => now);
      final notifier = container.read(sessionProvider.notifier);
      notifier.start([_task(focus: 1500, brk: 0), _task(focus: 600, brk: 0)]);

      pass(const Duration(minutes: 5));
      notifier.skip();
      pass(const Duration(minutes: 10));
      notifier.sync();

      expect(container.read(statsProvider).history.single.focusMinutes, 15);
      container.dispose();
    });
  });

  group('pause and stop', () {
    test('togglePause flips isRunning both ways', () async {
      final container = await _warmContainer();
      final notifier = container.read(sessionProvider.notifier);
      notifier.start([_task()]);

      notifier.togglePause();
      expect(container.read(sessionProvider)!.isRunning, isFalse);

      notifier.togglePause();
      expect(container.read(sessionProvider)!.isRunning, isTrue);

      container.dispose();
    });

    test('togglePause is inert on a finished session', () async {
      final container = await _warmContainer();
      final notifier = container.read(sessionProvider.notifier);
      notifier.start([_task(focus: 60, brk: 0)]);
      notifier.skip();

      notifier.togglePause();

      expect(container.read(sessionProvider)!.phase, SessionPhase.done);
      expect(container.read(sessionProvider)!.isRunning, isFalse);

      container.dispose();
    });

    test('stop clears the session and its saved copy', () async {
      final container = await _warmContainer();
      final notifier = container.read(sessionProvider.notifier);
      notifier.start([_task()]);
      await pumpEventQueue();

      notifier.stop();
      await pumpEventQueue();

      expect(container.read(sessionProvider), isNull);
      final prefs = await SharedPreferences.getInstance();
      expect(prefs.getString('persisted_session'), isNull);

      container.dispose();
    });
  });

  group('stats', () {
    test('a completed session is recorded once', () async {
      final container = await _warmContainer();
      final notifier = container.read(sessionProvider.notifier);
      notifier.start([
        _task(title: 'first', focus: 60, brk: 0),
        _task(title: 'second', focus: 60, brk: 0),
      ]);

      notifier.skip();
      notifier.skip();

      final stats = container.read(statsProvider);
      expect(container.read(sessionProvider)!.phase, SessionPhase.done);
      expect(stats.totalSessions, 1);
      expect(stats.history.single.taskCount, 2);
      // Both were skipped the moment they began.
      expect(stats.history.single.focusMinutes, 0);
      expect(stats.history.single.taskTitles, ['first', 'second']);

      container.dispose();
    });

    test('an abandoned session is not recorded', () async {
      final container = await _warmContainer();
      final notifier = container.read(sessionProvider.notifier);
      notifier.start([_task(), _task()]);

      notifier.stop();

      expect(container.read(statsProvider).totalSessions, 0);
      container.dispose();
    });
  });

  group('notification side effects', () {
    test('starting a session schedules every phase ahead', () async {
      SharedPreferences.setMockInitialValues({
        'sounds_enabled': false,
        'notifications_enabled': true,
      });
      final container = await _warmContainer();
      notificationCalls.clear();

      container
          .read(sessionProvider.notifier)
          .start([_task(), _task(brk: 0), _task()]);
      await pumpEventQueue();

      expect(notificationCalls.where((c) => c == 'zonedSchedule'), hasLength(5));
      container.dispose();
    });

    test('alerts ring with their own chime on iPhone unless sounds are off', () async {
      debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
      addTearDown(() => debugDefaultTargetPlatformOverride = null);
      IOSFlutterLocalNotificationsPlugin.registerWith();
      final rings = <Object?>[];
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(
              const MethodChannel(
                  'dexterous.com/flutter/local_notifications'), (call) async {
        if (call.method == 'zonedSchedule') {
          final arguments = call.arguments as Map;
          rings.add((arguments['platformSpecifics'] as Map)['sound']);
        }
        return null;
      });
      SharedPreferences.setMockInitialValues({
        'sounds_enabled': true,
        'notifications_enabled': true,
      });
      final container = await _warmContainer();

      container.read(sessionProvider.notifier).start([_task()]);
      await pumpEventQueue();
      expect(rings, ['focus_end.wav', 'complete.wav']);

      rings.clear();
      await container.read(soundsEnabledProvider.notifier).set(false);
      await pumpEventQueue();
      expect(rings, [null, null]);
      container.dispose();
    });

    test('Android alerts ring only while the app is hidden', () async {
      final channels = <Object?>[];
      final categories = <Object?>[];
      final shown = <Object?>[];
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(
              const MethodChannel(
                  'dexterous.com/flutter/local_notifications'), (call) async {
        if (call.method == 'zonedSchedule') {
          final arguments = call.arguments as Map;
          channels.add((arguments['platformSpecifics'] as Map)['channelId']);
          categories.add((arguments['platformSpecifics'] as Map)['category']);
        }
        if (call.method == 'show') shown.add(call.arguments);
        return call.method == 'canScheduleExactNotifications' ? true : null;
      });
      final binding = TestWidgetsFlutterBinding.ensureInitialized();
      addTearDown(binding.resetInternalState);
      SharedPreferences.setMockInitialValues({
        'sounds_enabled': true,
        'notifications_enabled': true,
      });
      var now = DateTime.now();
      final container = ProviderContainer(
        overrides: [clockProvider.overrideWithValue(() => now)],
      );
      container.read(soundsEnabledProvider);
      container.read(notificationsEnabledProvider);
      final notifier = container.read(sessionProvider.notifier);
      await pumpEventQueue();

      notifier.start([_task(focus: 60, brk: 30), _task(brk: 0)]);
      await pumpEventQueue();
      expect(channels, everyElement('flowdo_silent'));

      channels.clear();
      binding.handleAppLifecycleStateChanged(AppLifecycleState.paused);
      await pumpEventQueue();
      expect(channels, [
        'flowdo_focus_end',
        'flowdo_break_end',
        'flowdo_complete',
      ]);

      expect(categories.last, 'alarm');

      // Still awake when focus ends: the scheduled alert is the one to ring.
      now = now.add(const Duration(seconds: 60));
      notifier.sync();
      await pumpEventQueue();
      expect(container.read(sessionProvider)!.phase, SessionPhase.breakTime);
      expect(shown, isEmpty);

      channels.clear();
      binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
      await pumpEventQueue();
      expect(channels, everyElement('flowdo_silent'));
      container.dispose();
    });

    group('countdown when locked', () {
      late List<Map> scheduled;

      Future<ProviderContainer> start(List<Task> tasks) async {
        debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
        addTearDown(() => debugDefaultTargetPlatformOverride = null);
        IOSFlutterLocalNotificationsPlugin.registerWith();
        scheduled = [];
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
            .setMockMethodCallHandler(
                const MethodChannel(
                    'dexterous.com/flutter/local_notifications'), (call) async {
          if (call.method == 'zonedSchedule') scheduled.add(call.arguments);
          return null;
        });
        SharedPreferences.setMockInitialValues({
          'sounds_enabled': true,
          'notifications_enabled': true,
        });
        final container = await _warmContainer();
        container.read(lockedCountdownProvider);
        await pumpEventQueue();
        container.read(sessionProvider.notifier).start(tasks);
        await pumpEventQueue(times: 400);
        return container;
      }

      List<Object?> sounds() => [
        for (final call in scheduled) (call['platformSpecifics'] as Map)['sound'],
      ];

      test('is off until switched on, then ticks before each end', () async {
        final container = await start([_task()]);
        expect(sounds(), ['focus_end.wav', 'complete.wav']);

        scheduled.clear();
        await container.read(lockedCountdownProvider.notifier).set(true);
        await pumpEventQueue();
        expect(sounds(), [
          'countdown_5.wav',
          'focus_end.wav',
          'countdown_5.wav',
          'complete.wav',
        ]);
        final times = [
          for (final call in scheduled)
            DateTime.parse(call['scheduledDateTime'] as String),
        ];
        expect(times[1].difference(times[0]).inSeconds, 5);
        expect(scheduled.map((c) => c['id']).toSet(), hasLength(4));

        scheduled.clear();
        await container.read(countdownSecondsProvider.notifier).set(10);
        await pumpEventQueue();
        expect(sounds().first, 'countdown_10.wav');

        // Without sounds there is nothing to tick with.
        scheduled.clear();
        await container.read(soundsEnabledProvider.notifier).set(false);
        await pumpEventQueue();
        expect(sounds(), [null, null]);
        container.dispose();
      });

      test('leaves out phases that are too short', () async {
        final container = await start([_task(focus: 60, brk: 4)]);
        scheduled.clear();
        await container.read(lockedCountdownProvider.notifier).set(true);
        await pumpEventQueue();
        expect(sounds(), ['countdown_5.wav', 'focus_end.wav', 'complete.wav']);
        container.dispose();
      });

      test('stays under the iOS limit of 64 pending', () async {
        final container =
            await start([for (var i = 0; i < 60; i++) _task()]);
        scheduled.clear();
        await container.read(lockedCountdownProvider.notifier).set(true);
        await pumpEventQueue(times: 400);
        expect(scheduled, hasLength(60));
        expect(sounds().last, isNot(startsWith('countdown')));
        container.dispose();
      });
    });

    test('every chime ships with the Android app', () {
      for (final chime in Chime.values) {
        final file = 'android/app/src/main/res/raw/${chime.file}.wav';
        expect(File(file).existsSync(), isTrue, reason: file);
      }
    });

    test('a long session stays under the iOS limit of 64 pending', () async {
      SharedPreferences.setMockInitialValues({
        'sounds_enabled': false,
        'notifications_enabled': true,
      });
      final container = await _warmContainer();
      notificationCalls.clear();

      container
          .read(sessionProvider.notifier)
          .start([for (var i = 0; i < 60; i++) _task()]);
      await pumpEventQueue(times: 400);

      expect(notificationCalls.where((c) => c == 'zonedSchedule'), hasLength(60));
      container.dispose();
    });

    test('nothing is scheduled while notifications are switched off', () async {
      final container = await _warmContainer();
      notificationCalls.clear();

      container.read(sessionProvider.notifier).start([_task()]);
      await pumpEventQueue();

      expect(notificationCalls, isNot(contains('zonedSchedule')));
      container.dispose();
    });

    test('switching notifications off mid-session clears the schedule',
        () async {
      SharedPreferences.setMockInitialValues({
        'sounds_enabled': false,
        'notifications_enabled': true,
      });
      final container = await _warmContainer();
      container.read(sessionProvider.notifier).start([_task()]);
      await pumpEventQueue();
      notificationCalls.clear();

      await container.read(notificationsEnabledProvider.notifier).set(false);
      await pumpEventQueue();

      expect(notificationCalls, ['cancelAllPendingNotifications']);
      container.dispose();
    });

    test('one failed schedule does not block the next', () async {
      SharedPreferences.setMockInitialValues({
        'sounds_enabled': false,
        'notifications_enabled': true,
      });
      final container = await _warmContainer();
      final notifier = container.read(sessionProvider.notifier);

      clearNotificationStub(); // every call now throws MissingPluginException
      notifier.start([_task()]);
      await pumpEventQueue();

      stubNotificationPlugin();
      notifier.start([_task()]);
      await pumpEventQueue();

      expect(notificationCalls, contains('zonedSchedule'));
      container.dispose();
    });

    test('a pause landing mid-schedule leaves nothing pending', () async {
      SharedPreferences.setMockInitialValues({
        'sounds_enabled': false,
        'notifications_enabled': true,
      });
      final container = await _warmContainer();
      notificationCalls.clear();

      final notifier = container.read(sessionProvider.notifier);
      notifier.start([for (var i = 0; i < 20; i++) _task()]);
      await pumpEventQueue(times: 5);
      notifier.togglePause();
      await pumpEventQueue(times: 400);

      final lastClear =
          notificationCalls.lastIndexOf('cancelAllPendingNotifications');
      expect(notificationCalls.lastIndexOf('zonedSchedule'), lessThan(lastClear));
      container.dispose();
    });

    test('pausing cancels the pending phase end', () async {
      final container = await _warmContainer();
      final notifier = container.read(sessionProvider.notifier);
      notifier.start([_task(focus: 300)]);
      await pumpEventQueue();
      notificationCalls.clear();

      notifier.togglePause();
      await pumpEventQueue();

      expect(notificationCalls, ['cancelAllPendingNotifications']);
      container.dispose();
    });

    test('stopping cancels every scheduled alert', () async {
      final container = await _warmContainer();
      final notifier = container.read(sessionProvider.notifier);
      notifier.start([_task(focus: 300)]);
      await pumpEventQueue();
      notificationCalls.clear();

      notifier.stop();
      await pumpEventQueue();

      expect(notificationCalls, contains('cancelAll'));
      container.dispose();
    });

    test('an alert is shown when notifications are on', () async {
      SharedPreferences.setMockInitialValues({
        'sounds_enabled': false,
        'notifications_enabled': true,
      });
      final container = await _warmContainer();
      final notifier = container.read(sessionProvider.notifier);
      notifier.start([_task(focus: 60, brk: 0)]);
      await pumpEventQueue();
      notificationCalls.clear();

      notifier.skip(); // completes the session
      await pumpEventQueue();

      expect(notificationCalls, contains('show'));
      container.dispose();
    });

    test('no alert is shown while notifications are switched off', () async {
      final container = await _warmContainer();
      final notifier = container.read(sessionProvider.notifier);
      notifier.start([_task(focus: 60, brk: 0)]);
      await pumpEventQueue();
      notificationCalls.clear();

      notifier.skip(); // completes the session
      await pumpEventQueue();

      expect(container.read(sessionProvider)!.phase, SessionPhase.done);
      expect(notificationCalls, isNot(contains('show')));
      container.dispose();
    });
  });

  group('cycle helpers', () {
    SessionState stateAt(int index, {int cycleSize = 0, int tasks = 4}) =>
        SessionState(
          tasks: [for (var i = 0; i < tasks; i++) _task()],
          currentIndex: index,
          phase: SessionPhase.focus,
          secondsRemaining: 30,
          isRunning: true,
          cycleSize: cycleSize,
        );

    test('report position within a looping session', () {
      final state = stateAt(2, cycleSize: 2);
      expect(state.currentCycle, 2);
      expect(state.totalCycles, 2);
      expect(state.indexInCycle, 0);
      expect(state.tasksPerCycle, 2);
    });

    test('collapse to a single cycle when there is no looping', () {
      final state = stateAt(2);
      expect(state.currentCycle, 1);
      expect(state.totalCycles, 1);
      expect(state.indexInCycle, 2);
      expect(state.tasksPerCycle, 4);
    });
  });

  group('persistence', () {
    test('start saves the session', () async {
      final container = await _warmContainer();
      container.read(sessionProvider.notifier).start([_task(focus: 120)]);
      await pumpEventQueue();

      final prefs = await SharedPreferences.getInstance();
      final saved =
          jsonDecode(prefs.getString('persisted_session')!) as Map<String, dynamic>;

      expect(saved['secondsRemaining'], 120);
      expect(saved['phase'], 'focus');
      expect(saved['isRunning'], isTrue);

      container.dispose();
    });

    test('completing a session removes the saved copy', () async {
      final container = await _warmContainer();
      final notifier = container.read(sessionProvider.notifier);
      notifier.start([_task(focus: 60, brk: 0)]);
      await pumpEventQueue();

      notifier.skip();
      await pumpEventQueue();

      final prefs = await SharedPreferences.getInstance();
      expect(prefs.getString('persisted_session'), isNull);

      container.dispose();
    });
  });

  group('restore', () {
    test('a recent running session resumes with time deducted', () async {
      SharedPreferences.setMockInitialValues({
        'sounds_enabled': false,
        'notifications_enabled': false,
        'persisted_session': _persistedSession(
          tasks: [_task(title: 'saved', focus: 600, brk: 30)],
          secondsRemaining: 600,
          savedAt: DateTime.now().subtract(const Duration(seconds: 30)),
        ),
      });

      final container = await _warmContainer();

      final state = container.read(sessionProvider)!;
      expect(state.currentTask!.title, 'saved');
      expect(state.isRunning, isTrue);
      expect(state.secondsRemaining, inInclusiveRange(569, 570));

      container.dispose();
    });

    test('a session saved over 24h ago is discarded', () async {
      SharedPreferences.setMockInitialValues({
        'sounds_enabled': false,
        'notifications_enabled': false,
        'persisted_session': _persistedSession(
          tasks: [_task()],
          secondsRemaining: 600,
          savedAt: DateTime.now().subtract(const Duration(hours: 25)),
        ),
      });

      final container = await _warmContainer();

      expect(container.read(sessionProvider), isNull);
      final prefs = await SharedPreferences.getInstance();
      expect(prefs.getString('persisted_session'), isNull);

      container.dispose();
    });

    test('a paused session comes back paused, with no time lost', () async {
      SharedPreferences.setMockInitialValues({
        'sounds_enabled': false,
        'notifications_enabled': false,
        'persisted_session': _persistedSession(
          tasks: [_task()],
          secondsRemaining: 600,
          savedAt: DateTime.now().subtract(const Duration(hours: 2)),
          isRunning: false,
        ),
      });

      final container = await _warmContainer();

      final state = container.read(sessionProvider)!;
      expect(state.isRunning, isFalse);
      expect(state.secondsRemaining, 600);
      container.dispose();
    });

    test('a session that ended while the app was closed is recorded, on top of '
        'the history already there', () async {
      final savedAt = DateTime.now().subtract(const Duration(hours: 1));
      SharedPreferences.setMockInitialValues({
        'sounds_enabled': false,
        'notifications_enabled': false,
        'stats_total': 7,
        'persisted_session': _persistedSession(
          tasks: [_task(focus: 600, brk: 60), _task(focus: 600, brk: 60)],
          secondsRemaining: 600,
          savedAt: savedAt,
        ),
      });

      // Not the warmed one: the stats must still be unread at this point.
      final container = ProviderContainer();
      final notifier = container.read(sessionProvider.notifier);
      _pumpFrame();
      await notifier.restored;
      await pumpEventQueue();

      expect(container.read(sessionProvider)!.phase, SessionPhase.done);
      final stats = container.read(statsProvider);
      expect(stats.totalSessions, 8);
      expect(stats.history.single.focusMinutes, 20);
      expect(
        stats.history.single.completedAt
            .difference(savedAt.add(const Duration(minutes: 22)))
            .inSeconds,
        0,
      );
      container.dispose();
    });

    test('a saved session never replaces one already started', () async {
      SharedPreferences.setMockInitialValues({
        'sounds_enabled': false,
        'notifications_enabled': false,
        'persisted_session': _persistedSession(
          tasks: [_task(title: 'saved')],
          secondsRemaining: 60,
          savedAt: DateTime.now(),
        ),
      });
      final container = ProviderContainer();
      final notifier = container.read(sessionProvider.notifier);
      notifier.start([_task(title: 'new')]);
      _pumpFrame();
      await notifier.restored;

      expect(container.read(sessionProvider)!.currentTask!.title, 'new');
      container.dispose();
    });

    test('an unreadable save is dropped rather than blocking launch', () async {
      SharedPreferences.setMockInitialValues({
        'sounds_enabled': false,
        'notifications_enabled': false,
        'persisted_session': '{broken',
      });
      final container = await _warmContainer();

      await container.read(sessionProvider.notifier).restored;
      expect(container.read(sessionProvider), isNull);
      final prefs = await SharedPreferences.getInstance();
      expect(prefs.getString('persisted_session'), isNull);
      container.dispose();
    });

    test('nothing is restored without a saved session', () async {
      final container = await _warmContainer();

      expect(container.read(sessionProvider), isNull);
      container.dispose();
    });
  });
}
