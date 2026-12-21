import 'dart:convert';
import 'package:flutter_riverpod/legacy.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/session_record.dart';
import 'session_provider.dart';

class StatsState {
  const StatsState({
    required this.totalSessions,
    required this.currentStreak,
    required this.lastSessionDay,
    required this.history,
  });

  final int totalSessions;
  final int currentStreak;
  final int lastSessionDay; // days since Unix epoch
  final List<SessionRecord> history;

  bool get hasStats => totalSessions > 0;

  /// The streak as of now: still standing through the day after the last
  /// session, gone once a whole day has been missed.
  int get liveStreak =>
      lastSessionDay >= localDay(DateTime.now()) - 1 ? currentStreak : 0;
}

/// The calendar day [time] falls on where the user is, as days since the epoch.
int localDay(DateTime time) {
  final t = time.toLocal();
  return DateTime.utc(
    t.year,
    t.month,
    t.day,
  ).difference(DateTime.utc(1970)).inDays;
}

class StatsNotifier extends StateNotifier<StatsState> {
  StatsNotifier()
    : super(
        const StatsState(
          totalSessions: 0,
          currentStreak: 0,
          lastSessionDay: 0,
          history: [],
        ),
      ) {
    _loading = _load().whenComplete(() => _loading = null);
  }

  /// Null once the stored stats are in. Recording before that would write the
  /// empty state over them.
  Future<void>? _loading;

  static const _kTotal = 'stats_total';
  static const _kStreak = 'stats_streak';
  static const _kLastDay = 'stats_last_day';
  static const _kHistory = 'session_history';

  Future<void> _load() async {
    final p = await SharedPreferences.getInstance();
    if (!mounted) return;
    final historyJson = p.getString(_kHistory);
    List<SessionRecord> history = [];
    if (historyJson != null) {
      final list = jsonDecode(historyJson) as List;
      history = list
          .map((e) => SessionRecord.fromJson(e as Map<String, dynamic>))
          .toList();
    }
    state = StatsState(
      totalSessions: p.getInt(_kTotal) ?? 0,
      currentStreak: p.getInt(_kStreak) ?? 0,
      lastSessionDay: p.getInt(_kLastDay) ?? 0,
      history: history,
    );
  }

  Future<void> recordSession(SessionState session, DateTime completedAt) async {
    if (_loading case final loading?) await loading;
    final today = localDay(completedAt);
    final last = state.lastSessionDay;

    final streak = last == today
        ? state.currentStreak
        : last == today - 1
        ? state.currentStreak + 1
        : 1;
    final total = state.totalSessions + 1;

    final record = SessionRecord(
      completedAt: completedAt.toLocal(),
      focusMinutes: session.focusedSeconds ~/ 60,
      taskCount: session.tasks.length,
      taskTitles: session.tasks.map((t) => t.title).toList(),
    );

    final newHistory = [record, ...state.history].take(50).toList();

    state = StatsState(
      totalSessions: total,
      currentStreak: streak,
      lastSessionDay: today,
      history: newHistory,
    );

    final p = await SharedPreferences.getInstance();
    await p.setInt(_kTotal, total);
    await p.setInt(_kStreak, streak);
    await p.setInt(_kLastDay, today);
    await p.setString(
      _kHistory,
      jsonEncode(newHistory.map((r) => r.toJson()).toList()),
    );
  }
}

final statsProvider = StateNotifierProvider<StatsNotifier, StatsState>(
  (ref) => StatsNotifier(),
);
