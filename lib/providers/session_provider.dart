import 'dart:async';
import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/widgets.dart'
    show AppLifecycleListener, AppLifecycleState;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../l10n/l10n.dart';
import '../models/task.dart';
import '../providers/defaults_provider.dart';
import '../providers/features_provider.dart';
import '../providers/locale_provider.dart';
import '../providers/locked_countdown_provider.dart';
import '../providers/notifications_provider.dart';
import '../providers/sounds_provider.dart';
import '../providers/stats_provider.dart';
import '../services/notification_service.dart';
import '../services/sound_service.dart';
import '../services/widget_service.dart';

enum SessionPhase { focus, breakTime, done }

class SessionState {
  final List<Task> tasks;
  final int currentIndex;
  final SessionPhase phase;
  final int secondsRemaining;
  final bool isRunning;
  final int cycleSize; // 0 = no looping; N = N tasks per cycle
  final String origin; // route to return to when session ends

  /// Focus time actually spent so far, in finished or skipped focus phases.
  final int focusedSeconds;

  const SessionState({
    required this.tasks,
    required this.currentIndex,
    required this.phase,
    required this.secondsRemaining,
    required this.isRunning,
    this.cycleSize = 0,
    this.origin = '/',
    this.focusedSeconds = 0,
  });

  Task? get currentTask =>
      currentIndex < tasks.length ? tasks[currentIndex] : null;

  int get totalSeconds {
    final task = currentTask;
    if (task == null) return 1;
    return phase == SessionPhase.focus ? task.focusSeconds : task.breakSeconds;
  }

  // Cycle-aware progress helpers
  int get currentCycle => cycleSize > 0 ? currentIndex ~/ cycleSize + 1 : 1;
  int get totalCycles => cycleSize > 0 ? tasks.length ~/ cycleSize : 1;
  int get indexInCycle =>
      cycleSize > 0 ? currentIndex % cycleSize : currentIndex;
  int get tasksPerCycle => cycleSize > 0 ? cycleSize : tasks.length;

  SessionState copyWith({
    int? currentIndex,
    SessionPhase? phase,
    int? secondsRemaining,
    bool? isRunning,
    int? focusedSeconds,
  }) => SessionState(
    tasks: tasks,
    currentIndex: currentIndex ?? this.currentIndex,
    phase: phase ?? this.phase,
    secondsRemaining: secondsRemaining ?? this.secondsRemaining,
    isRunning: isRunning ?? this.isRunning,
    cycleSize: cycleSize,
    origin: origin,
    focusedSeconds: focusedSeconds ?? this.focusedSeconds,
  );
}

const _kSession = 'persisted_session';

/// How long after a phase ends the app still announces it itself. Past this the
/// process was asleep, and the alert scheduled with the OS has already fired.
const _onTime = Duration(seconds: 2);

/// iOS keeps at most 64 pending notifications per app and drops the rest.
const _maxScheduledAlerts = 60;

/// How long a saved session can still be picked up again.
const _keepFor = Duration(hours: 24);

/// Where the engine reads the time. Tests override it to move the clock.
final clockProvider = Provider<DateTime Function()>((ref) => DateTime.now);

class SessionNotifier extends StateNotifier<SessionState?> {
  SessionNotifier(this._ref) : super(null) {
    // Also corrects the schedule when the stored setting loads after a session
    // has already started.
    _ref.listen(notificationsEnabledProvider, (_, _) => _scheduleAlerts());
    _ref.listen(soundsEnabledProvider, (_, _) => _scheduleAlerts());
    _ref.listen(lockedCountdownProvider, (_, _) => _scheduleAlerts());
    _ref.listen(countdownSecondsProvider, (_, _) => _scheduleAlerts());
    // Alerts already handed to the OS carry their text; reword them.
    _ref.listen(appLocaleProvider, (_, _) => _handOver());
    _ref.listen(featuresProvider, (_, _) => _updateWidget());
    _lifecycle = AppLifecycleListener(onStateChange: _onLifecycle);
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      try {
        await _restoreIfNeeded();
      } catch (e) {
        // An unreadable save must not keep the app on the splash screen.
        debugPrint('Could not restore the session: $e');
        await _clearPersisted();
      } finally {
        // A restored session has already told the widget about itself.
        if (mounted && state?.isRunning != true) _updateWidget();
        _restored.complete();
      }
    });
  }

  final Ref _ref;
  final _restored = Completer<void>();
  Timer? _timer;
  late final AppLifecycleListener _lifecycle;

  /// Whether the app is on screen, and so plays its own chimes.
  bool _onScreen = _isOnScreen(SchedulerBinding.instance.lifecycleState);

  /// When the current phase ends. Null while paused and once the session is
  /// over, when [SessionState.secondsRemaining] is all there is to know.
  DateTime? _endsAt;

  /// Completes once a saved session, if there was one, is back in [state].
  Future<void> get restored => _restored.future;

  DateTime _now() => _ref.read(clockProvider)();

  static bool _isOnScreen(AppLifecycleState? state) => switch (state) {
    null || AppLifecycleState.resumed || AppLifecycleState.inactive => true,
    _ => false,
  };

  void _onLifecycle(AppLifecycleState lifecycle) {
    final onScreen = _isOnScreen(lifecycle);
    if (onScreen == _onScreen) return;
    _onScreen = onScreen;
    if (onScreen) NotificationService.clearCountdowns();
    // Android rings scheduled alerts even over the open app, so they carry a
    // chime only while it is hidden. iOS makes that distinction by itself.
    if (defaultTargetPlatform == TargetPlatform.android && _endsAt != null) {
      _scheduleAlerts();
    }
  }

  /// Whether the alerts scheduled with the OS announce the end of a phase, and
  /// the app must keep quiet. A hidden app on a phone may be suspended at any
  /// moment, and even before that iOS does not let it play.
  bool get _leaveToOS =>
      !_onScreen &&
      (defaultTargetPlatform == TargetPlatform.android ||
          defaultTargetPlatform == TargetPlatform.iOS) &&
      _ref.read(notificationsEnabledProvider);

  /// [cycleSize] — how many tasks form one cycle. 0 means no looping.
  /// [origin] — the route to navigate back to when the session ends.
  void start(List<Task> tasks, {int cycleSize = 0, String origin = '/'}) {
    if (tasks.isEmpty) return;
    _run(
      SessionState(
        tasks: tasks,
        currentIndex: 0,
        phase: SessionPhase.focus,
        secondsRemaining: tasks.first.focusSeconds,
        isRunning: true,
        cycleSize: cycleSize,
        origin: origin,
      ),
    );
  }

  void togglePause() {
    // Settle any phase that ended since the last tick before freezing it.
    sync();
    final s = state;
    if (s == null || s.phase == SessionPhase.done) return;
    if (s.isRunning) {
      _timer?.cancel();
      _endsAt = null;
      state = s.copyWith(isRunning: false);
      _handOver();
      _persist();
    } else {
      _run(s.copyWith(isRunning: true));
    }
  }

  void skip() {
    // Back from the background, the phase on screen may be long over.
    sync();
    final s = state;
    if (s == null || s.phase == SessionPhase.done) return;
    final spent = s.phase == SessionPhase.focus
        ? s.totalSeconds - s.secondsRemaining
        : 0;
    _notify(s);
    final next = _following(s, spent);
    if (next.phase == SessionPhase.done) {
      _finish(next, _now());
    } else {
      _run(next);
    }
  }

  void stop() {
    _timer?.cancel();
    _endsAt = null;
    NotificationService.cancelAll();
    _clearPersisted();
    state = null;
    _updateWidget();
  }

  /// Runs [s] from now, its phase ending [SessionState.secondsRemaining] away.
  void _run(SessionState s) {
    _endsAt = _now().add(Duration(seconds: s.secondsRemaining));
    state = s;
    _handOver();
    _persist();
    _startTicking();
  }

  void _startTicking() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) => sync());
  }

  /// Brings the session in line with the clock, through as many phases as have
  /// ended since the last call. The OS suspends the app in the background, so
  /// that can be a whole session's worth.
  void sync() {
    final s = state;
    final endsAt = _endsAt;
    if (s == null || endsAt == null || !s.isRunning) return;

    final left = endsAt.difference(_now());
    if (left <= Duration.zero) {
      _catchUp(s, endsAt);
      return;
    }
    final remaining = (left.inMilliseconds / 1000).ceil();
    if (remaining == s.secondsRemaining) return;
    state = s.copyWith(secondsRemaining: remaining);
    if (remaining <= _ref.read(countdownSecondsProvider) && !_leaveToOS) {
      _sound(SoundService.tick);
    }
  }

  void _catchUp(SessionState from, DateTime endedAt) {
    final now = _now();
    var s = from;
    var endsAt = endedAt;
    while (!endsAt.isAfter(now)) {
      if (now.difference(endsAt) <= _onTime && !_leaveToOS) {
        _playTransitionSound(s);
        _notify(s);
      }
      s = _following(s, s.phase == SessionPhase.focus ? s.totalSeconds : 0);
      if (s.phase == SessionPhase.done) {
        _finish(s, endsAt);
        return;
      }
      endsAt = endsAt.add(Duration(seconds: s.secondsRemaining));
    }
    _endsAt = endsAt;
    state = s.copyWith(
      secondsRemaining: (endsAt.difference(now).inMilliseconds / 1000).ceil(),
    );
    _persist();
    // The alerts ahead are already with the OS, unless there were too many to
    // hand over at once.
    final perPhase = _countsDownLocked ? 2 : 1;
    if (_phasesLeft(s) * perPhase >= _maxScheduledAlerts) _handOver();
  }

  /// The start of the phase after [s], with [focused] seconds banked.
  SessionState _following(SessionState s, int focused) {
    final banked = s.focusedSeconds + focused;
    final breakSecs = s.currentTask?.breakSeconds ?? 0;
    if (s.phase == SessionPhase.focus && breakSecs > 0) {
      return s.copyWith(
        phase: SessionPhase.breakTime,
        secondsRemaining: breakSecs,
        isRunning: true,
        focusedSeconds: banked,
      );
    }
    final nextIndex = s.currentIndex + 1;
    if (nextIndex >= s.tasks.length) {
      return s.copyWith(
        phase: SessionPhase.done,
        secondsRemaining: 0,
        isRunning: false,
        focusedSeconds: banked,
      );
    }
    return s.copyWith(
      currentIndex: nextIndex,
      phase: SessionPhase.focus,
      secondsRemaining: s.tasks[nextIndex].focusSeconds,
      isRunning: true,
      focusedSeconds: banked,
    );
  }

  void _finish(SessionState done, DateTime completedAt) {
    _timer?.cancel();
    _endsAt = null;
    state = done;
    _handOver();
    _ref.read(statsProvider.notifier).recordSession(done, completedAt);
    _clearPersisted();
  }

  void _playTransitionSound(SessionState s) {
    _sound(switch (_chimeFor(s)) {
      Chime.complete => SoundService.sessionComplete,
      Chime.focusEnd => SoundService.focusEnd,
      _ => SoundService.breakEnd,
    });
  }

  /// What rings when the phase [s] is in comes to an end.
  Chime _chimeFor(SessionState s) {
    if (_following(s, 0).phase == SessionPhase.done) return Chime.complete;
    return s.phase == SessionPhase.focus ? Chime.focusEnd : Chime.breakEnd;
  }

  int _phasesLeft(SessionState s) => (s.tasks.length - s.currentIndex) * 2;

  /// What to say when the phase [s] is in comes to an end. The id is the
  /// phase's place in the session, so showing an alert replaces its scheduled
  /// twin instead of doubling it.
  PhaseAlert _alertFor(SessionState s, DateTime at) {
    final isFocus = s.phase == SessionPhase.focus;
    final l = deviceL10n(_ref.read(appLocaleProvider));
    final task = l.alertTaskDone(s.currentTask?.title ?? l.alertTaskFallback);
    final (title, body) = switch (_following(s, 0).phase) {
      SessionPhase.done => (l.sessionComplete, l.alertSessionDoneBody),
      SessionPhase.breakTime => (task, l.alertBreakBody),
      SessionPhase.focus =>
        isFocus
            ? (task, l.alertNextTaskBody)
            : (l.alertBreakOver, l.alertBackToWork),
    };
    final ringsItself =
        _onScreen && defaultTargetPlatform == TargetPlatform.android;
    return PhaseAlert(
      id: s.currentIndex * 2 + (isFocus ? 1 : 2),
      title: title,
      body: body,
      at: at,
      chime: _ref.read(soundsEnabledProvider) && !ringsItself
          ? _chimeFor(s)
          : null,
    );
  }

  /// Whether the phone ticks through the last seconds for the suspended app.
  bool get _countsDownLocked =>
      _ref.read(lockedCountdownProvider) &&
      _ref.read(soundsEnabledProvider) &&
      _ref.read(notificationsEnabledProvider);

  /// The countdown to [end], or null if there is none to play: the phase [s] is
  /// in may be too short. Android would show it over the open app.
  PhaseAlert? _countdownTo(PhaseAlert end, SessionState s) {
    final seconds = _ref.read(countdownSecondsProvider);
    if (!_countsDownLocked || s.totalSeconds <= seconds) return null;
    if (_onScreen && defaultTargetPlatform == TargetPlatform.android) {
      return null;
    }
    final l = deviceL10n(_ref.read(appLocaleProvider));
    final countdown = Duration(seconds: seconds);
    return PhaseAlert.countdown(
      phaseId: end.id,
      title: l.alertSecondsLeft(seconds),
      body: s.phase == SessionPhase.focus
          ? s.currentTask?.title ?? l.phaseFocus
          : l.phaseBreak,
      at: end.at.subtract(countdown),
      countdown: countdown,
      chime: Chime.countdown(seconds),
    );
  }

  /// Hands the OS an alert for every phase still ahead, so they arrive with the
  /// app suspended. Clears them instead when nothing is running or
  /// notifications are off.
  void _scheduleAlerts() {
    var s = state;
    var endsAt = _endsAt;
    final alerts = <PhaseAlert>[];
    if (s != null &&
        endsAt != null &&
        _ref.read(notificationsEnabledProvider)) {
      while (s!.phase != SessionPhase.done &&
          alerts.length < _maxScheduledAlerts) {
        final end = _alertFor(s, endsAt!);
        final countdown = _countdownTo(end, s);
        if (countdown != null) {
          // Never the countdown without the end it leads to.
          if (alerts.length + 2 > _maxScheduledAlerts) break;
          alerts.add(countdown);
        }
        alerts.add(end);
        s = _following(s, 0);
        endsAt = endsAt.add(Duration(seconds: s.secondsRemaining));
      }
    }
    NotificationService.replaceScheduled(alerts);
  }

  /// Tells everything outside the app what is ahead.
  void _handOver() {
    _scheduleAlerts();
    _updateWidget();
  }

  /// Gives the home screen widget the phases ahead, ending in the idle look,
  /// so it keeps up while the app is suspended.
  void _updateWidget() {
    final now = _now();
    final l = deviceL10n(_ref.read(appLocaleProvider));
    String label(SessionState s) =>
        s.phase == SessionPhase.focus ? l.phaseFocus : l.phaseBreak;
    // Quick timer calls its one task "Focus"; once is enough.
    String? title(SessionState s) {
      final title = s.currentTask?.title;
      return s.phase == SessionPhase.focus && title != l.phaseFocus
          ? title
          : null;
    }

    final moments = <WidgetMoment>[];
    var idleFrom = now;
    var s = state;
    var endsAt = _endsAt;
    if (s != null && s.phase != SessionPhase.done && endsAt == null) {
      moments.add(
        WidgetMoment.paused(
          from: now,
          label: l.paused,
          title: title(s) ?? label(s),
          time: _clock(s.secondsRemaining),
          left: s.totalSeconds > 0 ? s.secondsRemaining / s.totalSeconds : 1,
          isBreak: s.phase == SessionPhase.breakTime,
        ),
      );
      idleFrom = now.add(_keepFor);
    } else if (s != null && endsAt != null) {
      var from = now;
      while (s!.phase != SessionPhase.done &&
          moments.length < _maxScheduledAlerts) {
        moments.add(
          WidgetMoment.running(
            from: from,
            label: label(s),
            title: title(s),
            startedAt: endsAt!.subtract(Duration(seconds: s.totalSeconds)),
            endsAt: endsAt,
            isBreak: s.phase == SessionPhase.breakTime,
          ),
        );
        from = endsAt;
        s = _following(s, 0);
        endsAt = endsAt.add(Duration(seconds: s.secondsRemaining));
      }
      idleFrom = from;
    }
    moments.add(
      WidgetMoment.idle(
        from: idleFrom,
        label: _ref.read(featuresProvider).timer
            ? l.quickTimer
            : l.tasksAndBreaks,
      ),
    );
    WidgetService.update(moments);
  }

  /// 1:05:09 or 05:09, the way the phone's own countdowns read.
  static String _clock(int seconds) {
    String two(int n) => n.toString().padLeft(2, '0');
    final h = seconds ~/ 3600;
    final rest = '${two(seconds % 3600 ~/ 60)}:${two(seconds % 60)}';
    return h > 0 ? '$h:$rest' : rest;
  }

  void _notify(SessionState ended) {
    if (_ref.read(notificationsEnabledProvider)) {
      NotificationService.show(_alertFor(ended, _now()));
    }
  }

  void _sound(Future<void> Function() fn) {
    if (_ref.read(soundsEnabledProvider)) fn();
  }

  /// Saved when something changes rather than on every tick: the end time says
  /// where the countdown is at any later moment.
  Future<void> _persist() async {
    final s = state;
    if (s == null) return;
    final data = jsonEncode({
      'tasks': s.tasks.map((t) => t.toJson()).toList(),
      'currentIndex': s.currentIndex,
      'phase': s.phase.name,
      'secondsRemaining': s.secondsRemaining,
      'isRunning': s.isRunning,
      'cycleSize': s.cycleSize,
      'origin': s.origin,
      'focusedSeconds': s.focusedSeconds,
      'savedAt': _now().toIso8601String(),
      // UTC, so a time zone change cannot shift it.
      'endsAt': _endsAt?.toUtc().toIso8601String(),
    });
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_kSession, data);
  }

  Future<void> _clearPersisted() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_kSession);
  }

  Future<void> _restoreIfNeeded() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_kSession);
    // A session started in the meantime outranks the saved one.
    if (raw == null || !mounted || state != null) return;

    final data = jsonDecode(raw) as Map<String, dynamic>;
    final savedAt = DateTime.tryParse(data['savedAt'] as String? ?? '');
    final tasks = (data['tasks'] as List)
        .map((e) => Task.fromJson(e as Map<String, dynamic>))
        .toList();
    final index = data['currentIndex'] as int? ?? 0;
    if (savedAt == null ||
        index >= tasks.length ||
        _now().difference(savedAt) > _keepFor) {
      await _clearPersisted();
      return;
    }

    final remaining = data['secondsRemaining'] as int? ?? 0;
    final isRunning = data['isRunning'] as bool? ?? false;
    state = SessionState(
      tasks: tasks,
      currentIndex: index,
      phase: SessionPhase.values.firstWhere(
        (p) => p.name == data['phase'],
        orElse: () => SessionPhase.focus,
      ),
      secondsRemaining: remaining,
      isRunning: isRunning,
      cycleSize: data['cycleSize'] as int? ?? 0,
      origin: data['origin'] as String? ?? '/',
      focusedSeconds: data['focusedSeconds'] as int? ?? 0,
    );
    if (!isRunning) return;

    // Saves from before endsAt was stored carry only the time of the save.
    _endsAt =
        DateTime.tryParse(data['endsAt'] as String? ?? '') ??
        savedAt.add(Duration(seconds: remaining));
    _startTicking();
    sync();
    _handOver();
  }

  @override
  void dispose() {
    _timer?.cancel();
    _lifecycle.dispose();
    super.dispose();
  }
}

final sessionProvider = StateNotifierProvider<SessionNotifier, SessionState?>(
  (ref) => SessionNotifier(ref),
);
