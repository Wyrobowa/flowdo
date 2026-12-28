import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:flowdo/models/task.dart';
import 'package:flowdo/providers/session_provider.dart';
import 'package:flowdo/providers/stats_provider.dart';

StatsState _stats({required int streak, required int daysAgo}) => StatsState(
  totalSessions: streak,
  currentStreak: streak,
  lastSessionDay: localDay(DateTime.now()) - daysAgo,
  history: const [],
);

SessionState _session({int focusedSeconds = 60}) => SessionState(
  tasks: [Task(title: 'Write', focusSeconds: 60)],
  currentIndex: 0,
  phase: SessionPhase.done,
  secondsRemaining: 0,
  isRunning: false,
  focusedSeconds: focusedSeconds,
);

/// Opens the stored stats, like a restart does.
Future<StatsNotifier> _open() async {
  final notifier = StatsNotifier();
  addTearDown(notifier.dispose);
  await pumpEventQueue();
  return notifier;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUp(() => SharedPreferences.setMockInitialValues({}));

  test('a day starts at local midnight', () {
    final late = localDay(DateTime(2026, 7, 1, 23, 59));
    final early = localDay(DateTime(2026, 7, 2, 0, 1));
    expect(early - late, 1);
    expect(localDay(DateTime(2026, 7, 2, 23, 59)), early);
  });

  test('a streak stands until a whole day is missed', () {
    expect(_stats(streak: 4, daysAgo: 0).liveStreak, 4);
    expect(_stats(streak: 4, daysAgo: 1).liveStreak, 4);
    expect(_stats(streak: 4, daysAgo: 2).liveStreak, 0);
  });

  group('recording a session', () {
    /// The streak after a session at each of [times].
    Future<List<int>> streaks(List<DateTime> times) async {
      final notifier = await _open();
      return [
        for (final time in times)
          await notifier
              .recordSession(_session(), time)
              .then((_) => notifier.state.currentStreak),
      ];
    }

    test('counts a day once, however many sessions it has', () async {
      expect(
        await streaks([
          DateTime(2026, 7, 1, 0, 1),
          DateTime(2026, 7, 1, 12),
          DateTime(2026, 7, 1, 23, 59),
        ]),
        [1, 1, 1],
      );
    });

    test('grows on the next day, even minutes later', () async {
      expect(
        await streaks([
          DateTime(2026, 12, 30, 23, 59),
          DateTime(2026, 12, 31, 0, 1),
          DateTime(2027, 1, 1, 23, 59),
        ]),
        [1, 2, 3],
      );
    });

    test('starts again after a missed day', () async {
      expect(
        await streaks([
          DateTime(2026, 7, 1),
          DateTime(2026, 7, 2),
          DateTime(2026, 7, 4),
          DateTime(2026, 7, 5),
        ]),
        [1, 2, 1, 2],
      );
    });

    test('goes on counting past the 50 sessions the history keeps', () async {
      final notifier = await _open();
      for (var i = 1; i <= 52; i++) {
        await notifier.recordSession(
          _session(focusedSeconds: i * 60),
          DateTime(2026, 7, 1, 8, i),
        );
      }

      for (final stats in [notifier.state, (await _open()).state]) {
        expect(stats.totalSessions, 52);
        expect(stats.currentStreak, 1);
        expect(stats.lastSessionDay, localDay(DateTime(2026, 7, 1)));
        // Newest first, and the two oldest are gone.
        expect(
          [for (final r in stats.history) r.focusMinutes],
          [for (var i = 52; i > 2; i--) i],
        );
        expect(stats.history.first.completedAt, DateTime(2026, 7, 1, 8, 52));
        expect(stats.history.first.taskTitles, ['Write']);
      }
    });
  });
}
