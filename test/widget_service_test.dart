import 'dart:convert';

import 'package:flutter/scheduler.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:flowdo/models/task.dart';
import 'package:flowdo/providers/defaults_provider.dart';
import 'package:flowdo/providers/features_provider.dart';
import 'package:flowdo/providers/session_provider.dart';
import 'package:flowdo/router.dart';
import 'package:flowdo/services/widget_service.dart';

import 'support/notification_stub.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  final start = DateTime(2026, 12, 29, 12);
  late DateTime now;
  late List<Map<String, dynamic>> shown;
  late ProviderContainer container;

  /// Seconds after [start].
  int at(Map<String, dynamic> moment, String key) =>
      (moment[key] as int) ~/ 1000 - start.millisecondsSinceEpoch ~/ 1000;

  Future<void> open([Map<String, Object> stored = const {}]) async {
    SharedPreferences.setMockInitialValues({
      'sounds_enabled': false,
      'notifications_enabled': false,
      'extras_unlocked': true,
      ...stored,
    });
    await loadPreferences();
    container = ProviderContainer(
      overrides: [clockProvider.overrideWithValue(() => now)],
    );
    container.read(sessionProvider.notifier);
    SchedulerBinding.instance
      ..handleBeginFrame(Duration.zero)
      ..handleDrawFrame();
    await pumpEventQueue();
  }

  SessionNotifier session() => container.read(sessionProvider.notifier);

  setUp(() {
    now = start;
    shown = [];
    stubNotificationPlugin();
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(WidgetService.channel, (call) async {
          shown = (jsonDecode(call.arguments as String) as List)
              .cast<Map<String, dynamic>>();
          return null;
        });
  });

  tearDown(() {
    container.dispose();
    clearNotificationStub();
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(WidgetService.channel, null);
  });

  final tasks = [
    Task(title: 'Write', focusSeconds: 600, breakSeconds: 60),
    Task(title: 'Read', focusSeconds: 300, breakSeconds: 0),
  ];

  test('offers Quick timer when nothing is running', () async {
    await open();
    expect(shown.single['label'], 'Quick timer');
    expect(shown.single.containsKey('endsAt'), isFalse);
    expect(widgetTarget(container), '/timer');
  });

  test('only offers Extras until they are bought', () async {
    await open({'extras_unlocked': false});
    session().start(tasks);
    expect(shown.single['label'], 'Unlock in Flowdo');
    expect(shown.single.containsKey('endsAt'), isFalse);
    expect(widgetTarget(container), '/extras');
  });

  test('offers the task list when Quick timer is off', () async {
    await open({'feature_timer': false});
    expect(shown.single['label'], 'Tasks & breaks');
    expect(widgetTarget(container), '/tasks');

    await container.read(featuresProvider.notifier).setTimer(true);
    expect(shown.single['label'], 'Quick timer');
  });

  test('knows every phase ahead and goes idle after the last', () async {
    await open();
    session().start(tasks);

    expect(shown.map((m) => m['label']), [
      'Focus',
      'Break',
      'Focus',
      'Quick timer',
    ]);
    expect(shown.map((m) => m['title']), ['Write', null, 'Read', null]);
    expect(shown.map((m) => m['isBreak']), [false, true, false, false]);
    expect(shown.map((m) => at(m, 'from')), [0, 600, 660, 960]);
    expect(shown.take(3).map((m) => at(m, 'startedAt')), [0, 600, 660]);
    expect(shown.take(3).map((m) => at(m, 'endsAt')), [600, 660, 960]);
    expect(widgetTarget(container), '/session');
  });

  test('stands still while paused, then picks the countdown up', () async {
    await open();
    session().start(tasks);
    now = start.add(const Duration(seconds: 90));
    session().togglePause();

    expect(shown.first['label'], 'Paused');
    expect(shown.first['time'], '08:30');
    expect(shown.first['left'], 0.85);
    expect(shown.first['title'], 'Write');
    expect(shown.first.containsKey('endsAt'), isFalse);
    // The app forgets a session left alone for a day, and so does the widget.
    expect(shown.last['label'], 'Quick timer');
    expect(at(shown.last, 'from'), 90 + 24 * 3600);

    now = start.add(const Duration(seconds: 200));
    session().togglePause();
    expect(at(shown.first, 'endsAt'), 200 + 510);
    // Begins before now, so a progress bar starts where it stopped.
    expect(at(shown.first, 'startedAt'), 110);
  });

  test('writes hours only when there are any', () async {
    await open();
    session().start([Task(title: 'Long', focusSeconds: 3909)]);
    session().togglePause();
    expect(shown.first['time'], '1:05:09');
  });

  test('says Focus once for a Quick timer session', () async {
    await open();
    session().start([Task(title: 'Focus', focusSeconds: 60)]);
    expect(shown.first['label'], 'Focus');
    expect(shown.first.containsKey('title'), isFalse);
  });

  test('goes idle when the session is stopped or finished', () async {
    await open();
    session().start(tasks);
    session().stop();
    expect(shown.single['label'], 'Quick timer');

    session().start(tasks);
    now = start.add(const Duration(hours: 1));
    session().sync();
    expect(shown.single['label'], 'Quick timer');
    // The finished session stays on its screen, but a tap starts afresh.
    expect(widgetTarget(container), '/timer');
  });
}
