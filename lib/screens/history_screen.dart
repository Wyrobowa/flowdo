import 'package:flutter/material.dart';
import '../l10n/l10n.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import '../extensions.dart';
import '../models/session_record.dart';
import '../providers/stats_provider.dart';
import '../widgets/back_to.dart';

class HistoryScreen extends ConsumerWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final history = ref.watch(statsProvider).history;
    final today = localDay(DateTime.now());

    return BackTo(
      route: '/settings',
      child: Scaffold(
        appBar: AppBar(
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            tooltip: context.l.back,
            onPressed: () => context.go('/settings'),
          ),
          title: Text(context.l.sessionHistory),
        ),
        body: history.isEmpty
            ? const _EmptyHistory()
            : ListView.builder(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 40),
                itemCount: history.length,
                itemBuilder: (context, index) {
                  final record = history[index];
                  final day = localDay(record.completedAt);
                  final startsDay =
                      index == 0 ||
                      localDay(history[index - 1].completedAt) != day;
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (startsDay)
                        Padding(
                          padding: const EdgeInsets.fromLTRB(4, 20, 4, 8),
                          child: Semantics(
                            header: true,
                            child: Text(
                              _dayLabel(
                                context,
                                record.completedAt,
                                today - day,
                              ),
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: context.mutedText,
                              ),
                            ),
                          ),
                        ),
                      _SessionCard(record: record),
                    ],
                  );
                },
              ),
      ),
    );
  }

  String _dayLabel(BuildContext context, DateTime date, int daysAgo) {
    if (daysAgo == 0) return context.l.today;
    if (daysAgo == 1) return context.l.yesterday;
    // e.g. "Sat, Dec 19", "sob., 19 gru", "12月19日(土)"
    return DateFormat.MMMEd(
      Localizations.localeOf(context).toString(),
    ).format(date);
  }
}

class _SessionCard extends StatelessWidget {
  const _SessionCard({required this.record});

  final SessionRecord record;

  @override
  Widget build(BuildContext context) {
    final count = record.taskCount;
    final time = TimeOfDay.fromDateTime(record.completedAt).format(context);
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 4),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    // Rounds repeat the list, so each title is named once.
                    record.taskTitles.toSet().join(', '),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    context.l.historyEntry(time, context.l.taskCount(count)),
                    style: TextStyle(fontSize: 13, color: context.mutedText),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 16),
            Text(
              Duration(minutes: record.focusMinutes).pretty(context.l),
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: context.focusColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _EmptyHistory extends StatelessWidget {
  const _EmptyHistory();

  @override
  Widget build(BuildContext context) => Center(
    child: Padding(
      padding: const EdgeInsets.all(40),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.history_rounded, size: 48, color: context.mutedText),
          const SizedBox(height: 16),
          Text(
            context.l.noSessions,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w700,
              letterSpacing: -0.3,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            context.l.noSessionsBody,
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 15, color: context.mutedText),
          ),
        ],
      ),
    ),
  );
}
