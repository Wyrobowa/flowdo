import 'package:flutter/material.dart';
import '../l10n/l10n.dart';
import 'package:flutter/semantics.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../extensions.dart';
import '../models/task.dart';
import '../providers/tasks_provider.dart';
import 'add_task_sheet.dart';

class TaskCard extends ConsumerWidget {
  const TaskCard({super.key, required this.task, required this.index});

  final Task task;
  final int index;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cs = Theme.of(context).colorScheme;
    return Dismissible(
      key: ValueKey(task.id),
      direction: DismissDirection.endToStart,
      background: Container(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 5),
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 20),
        decoration: BoxDecoration(
          color: Colors.red.shade400,
          borderRadius: BorderRadius.circular(16),
        ),
        child: const Icon(Icons.delete_outline, color: Colors.white),
      ),
      onDismissed: (_) {
        HapticFeedback.mediumImpact();
        ref.read(tasksProvider.notifier).remove(task.id);
      },
      child: Semantics(
        // The swipe gesture that deletes a task has no screen-reader
        // equivalent, so offer it through the actions menu.
        customSemanticsActions: {
          CustomSemanticsAction(label: context.l.deleteTask): () {
            HapticFeedback.mediumImpact();
            ref.read(tasksProvider.notifier).remove(task.id);
          },
        },
        child: Card(
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 5),
          child: InkWell(
            borderRadius: BorderRadius.circular(16),
            onTap: () => _openEdit(context),
            child: Padding(
              padding: const EdgeInsets.only(
                left: 6,
                right: 16,
                top: 14,
                bottom: 14,
              ),
              child: Row(
                children: [
                  Semantics(
                    button: true,
                    checked: task.isDone,
                    label: task.isDone
                        ? context.l.markNotDone
                        : context.l.markDone,
                    onTap: () => _toggle(ref),
                    excludeSemantics: true,
                    child: GestureDetector(
                      onTap: () => _toggle(ref),
                      behavior: HitTestBehavior.opaque,
                      child: SizedBox(
                        width: 48,
                        height: 48,
                        child: Center(
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 250),
                            curve: Curves.easeOut,
                            width: 28,
                            height: 28,
                            decoration: BoxDecoration(
                              color: task.isDone
                                  ? cs.primary.withValues(alpha: 0.15)
                                  : context.chipSurface,
                              shape: BoxShape.circle,
                            ),
                            child: AnimatedSwitcher(
                              duration: const Duration(milliseconds: 200),
                              switchInCurve: Curves.easeOut,
                              switchOutCurve: Curves.easeIn,
                              transitionBuilder: (child, anim) =>
                                  ScaleTransition(
                                    scale: anim,
                                    child: FadeTransition(
                                      opacity: anim,
                                      child: child,
                                    ),
                                  ),
                              child: task.isDone
                                  ? Icon(
                                      Icons.check,
                                      key: const ValueKey('done'),
                                      size: 16,
                                      color: cs.primary,
                                    )
                                  : Center(
                                      key: ValueKey(index),
                                      child: Text(
                                        '${index + 1}',
                                        style: TextStyle(
                                          fontSize: 12,
                                          fontWeight: FontWeight.w700,
                                          color: context.mutedText,
                                        ),
                                      ),
                                    ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 2),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        AnimatedDefaultTextStyle(
                          duration: const Duration(milliseconds: 250),
                          curve: Curves.easeOut,
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                            color: task.isDone
                                ? context.mutedText
                                : cs.onSurface,
                            decoration: task.isDone
                                ? TextDecoration.lineThrough
                                : TextDecoration.none,
                            decorationColor: context.mutedText,
                          ),
                          child: Text(task.title),
                        ),
                        const SizedBox(height: 4),
                        // "5 min de descanso" is three times "5m break", so
                        // the chips wrap instead of running off the card.
                        Wrap(
                          spacing: 6,
                          runSpacing: 4,
                          children: [
                            _TimeChip(
                              icon: Icons.timer_outlined,
                              label: Duration(
                                seconds: task.focusSeconds,
                              ).pretty(context.l),
                              color: context.mutedText,
                            ),
                            if (task.breakSeconds > 0)
                              _TimeChip(
                                icon: Icons.coffee_outlined,
                                label: context.l.breakAmount(
                                  Duration(
                                    seconds: task.breakSeconds,
                                  ).pretty(context.l),
                                ),
                                color: context.mutedText,
                              ),
                          ],
                        ),
                        if (task.notes.isNotEmpty) ...[
                          const SizedBox(height: 4),
                          Text(
                            task.notes,
                            style: TextStyle(
                              fontSize: 12,
                              color: context.mutedText,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                  ReorderableDragStartListener(
                    index: index,
                    child: Semantics(
                      label: context.l.reorder,
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Icon(
                          Icons.drag_handle,
                          color: cs.onSurface.withValues(alpha: 0.35),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _toggle(WidgetRef ref) {
    HapticFeedback.mediumImpact();
    ref.read(tasksProvider.notifier).toggleDone(task.id);
  }

  void _openEdit(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => AddTaskSheet(task: task),
    );
  }
}

class _TimeChip extends StatelessWidget {
  const _TimeChip({
    required this.icon,
    required this.label,
    required this.color,
  });

  final IconData icon;
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) => Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      Icon(icon, size: 12, color: color),
      const SizedBox(width: 3),
      Text(
        label,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w500,
          color: color,
        ),
      ),
    ],
  );
}
