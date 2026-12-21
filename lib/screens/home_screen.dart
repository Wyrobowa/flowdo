import 'package:flutter/material.dart';
import '../l10n/l10n.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../extensions.dart';
import '../widgets/back_to.dart';
import '../models/task.dart';
import '../providers/features_provider.dart';
import '../providers/session_provider.dart';
import '../providers/tasks_provider.dart';
import '../widgets/add_task_sheet.dart';
import '../widgets/repeat_picker.dart';
import '../widgets/task_card.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tasks = ref.watch(tasksProvider);
    final pending = ref.watch(pendingTasksProvider);
    final doneCount = tasks.where((t) => t.isDone).length;
    final home = ref.watch(homeRouteProvider);

    return BackTo(
      route: home == '/tasks' ? null : home,
      child: Scaffold(
        // The only text fields are in the sheet, which moves for the keyboard
        // itself. Resizing this screen behind it would just squash it.
        resizeToAvoidBottomInset: false,
        appBar: AppBar(
          // Nothing sits behind this screen when tasks are the only mode, so it
          // carries no back arrow then — and Settings has to be here either way,
          // since the mode picker it otherwise lives on may never be shown.
          automaticallyImplyLeading: false,
          leading: home == '/tasks'
              ? null
              : IconButton(
                  icon: const Icon(Icons.arrow_back),
                  tooltip: context.l.back,
                  onPressed: () => context.go(home),
                ),
          titleSpacing: home == '/tasks' ? 20 : null,
          title: Text(context.l.tasksAndBreaks),
          actions: [
            if (doneCount > 0)
              TextButton.icon(
                onPressed: () => ref.read(tasksProvider.notifier).resetDone(),
                icon: const Icon(Icons.refresh, size: 18),
                label: Text(context.l.reset),
              ),
            IconButton(
              icon: const Icon(Icons.settings_outlined),
              tooltip: context.l.settings,
              onPressed: () => context.go('/settings'),
            ),
            const SizedBox(width: 4),
          ],
        ),
        body: tasks.isEmpty
            ? _EmptyState(onAdd: () => _openAddTask(context))
            : Column(
                children: [
                  _ProgressHeader(tasks: tasks),
                  Expanded(
                    child: ReorderableListView.builder(
                      buildDefaultDragHandles: false,
                      // Room for the last card to scroll clear of the add button.
                      padding: const EdgeInsets.only(bottom: 88),
                      itemCount: tasks.length,
                      onReorder: (oldIndex, newIndex) => ref
                          .read(tasksProvider.notifier)
                          .reorder(oldIndex, newIndex),
                      itemBuilder: (_, i) => TaskCard(
                        key: ValueKey(tasks[i].id),
                        task: tasks[i],
                        index: i,
                      ),
                    ),
                  ),
                ],
              ),
        // The empty list has its own, larger add button.
        floatingActionButton: tasks.isEmpty
            ? null
            : FloatingActionButton(
                onPressed: () => _openAddTask(context),
                tooltip: context.l.addTask,
                child: const Icon(Icons.add_rounded),
              ),
        bottomNavigationBar: pending.isEmpty ? null : const _StartSessionBar(),
      ),
    );
  }

  void _openAddTask(BuildContext context) => showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (_) => const AddTaskSheet(),
  );
}

class _ProgressHeader extends StatelessWidget {
  const _ProgressHeader({required this.tasks});
  final List<Task> tasks;

  @override
  Widget build(BuildContext context) {
    final done = tasks.where((t) => t.isDone).length;
    final total = tasks.length;
    final progress = total == 0 ? 0.0 : done / total;
    final cs = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 4, 20, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Flexible(
                child: Text(
                  context.l.tasksDone(done, total),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 13,
                    color: context.mutedText,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Text(
                '${(progress * 100).round()}%',
                style: TextStyle(
                  fontSize: 13,
                  color: cs.primary,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: TweenAnimationBuilder<double>(
              tween: Tween(end: progress),
              duration: const Duration(milliseconds: 350),
              curve: Curves.easeOutCubic,
              builder: (context, value, _) => LinearProgressIndicator(
                value: value,
                minHeight: 5,
                backgroundColor: context.trackSurface,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _StartSessionBar extends ConsumerStatefulWidget {
  const _StartSessionBar();

  @override
  ConsumerState<_StartSessionBar> createState() => _StartSessionBarState();
}

class _StartSessionBarState extends ConsumerState<_StartSessionBar> {
  int _cycles = 1;

  /// What the button commits to: every pending task's focus and break, each
  /// pass of the list included. A break runs after the last task too, so no
  /// task is left out of the sum.
  Duration _total(List<Task> pending) => Duration(
    seconds:
        _cycles *
        pending.fold(0, (sum, t) => sum + t.focusSeconds + t.breakSeconds),
  );

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final pending = ref.watch(pendingTasksProvider);
    return Container(
      color: Theme.of(context).scaffoldBackgroundColor,
      padding: EdgeInsets.fromLTRB(
        20,
        12,
        20,
        MediaQuery.of(context).padding.bottom + 12,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  context.l.repeatList,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: cs.onSurface,
                  ),
                ),
              ),
              SizedBox(
                width: 168,
                child: RepeatPicker(
                  initial: _cycles,
                  // A pass here is the whole pending list, so the session is
                  // max x pending.length long: six passes of ten tasks is
                  // already a day of focus.
                  max: 6,
                  onChanged: (v) => setState(() => _cycles = v),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          FilledButton.icon(
            onPressed: () {
              HapticFeedback.mediumImpact();
              final tasks = _cycles > 1
                  ? [for (var i = 0; i < _cycles; i++) ...pending]
                  : pending;
              ref
                  .read(sessionProvider.notifier)
                  .start(
                    tasks,
                    cycleSize: _cycles > 1 ? pending.length : 0,
                    origin: '/tasks',
                  );
              context.go('/session');
            },
            icon: const Icon(Icons.play_arrow_rounded),
            label: Text(
              context.l.startSession(
                context.l.taskCount(pending.length),
                _total(pending).pretty(context.l),
              ),
            ),
            style: FilledButton.styleFrom(backgroundColor: cs.primary),
          ),
        ],
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState({required this.onAdd});
  final VoidCallback onAdd;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(40),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                color: cs.primary.withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(Icons.checklist_rounded, size: 36, color: cs.primary),
            ),
            const SizedBox(height: 20),
            Text(
              context.l.noTasks,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                letterSpacing: -0.3,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              context.l.noTasksBody,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                color: context.mutedText,
                height: 1.5,
              ),
            ),
            const SizedBox(height: 28),
            FilledButton.icon(
              onPressed: onAdd,
              icon: const Icon(Icons.add),
              label: Text(context.l.addFirstTask),
            ),
          ],
        ),
      ),
    );
  }
}
