import 'package:flutter_test/flutter_test.dart';

import 'package:flowdo/providers/stats_provider.dart';

StatsState _stats({required int streak, required int daysAgo}) => StatsState(
      totalSessions: streak,
      currentStreak: streak,
      lastSessionDay: localDay(DateTime.now()) - daysAgo,
      history: const [],
    );

void main() {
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
}
