import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:flowdo/models/task.dart';
import 'package:flowdo/providers/tasks_provider.dart';

Task _task(String id, {bool isDone = false}) =>
    Task(id: id, title: 'Task $id', focusSeconds: 60, isDone: isDone);

void _store(List<Task> tasks) => SharedPreferences.setMockInitialValues({
  'tasks_v1': jsonEncode([for (final t in tasks) t.toJson()]),
});

/// Opens the stored tasks, like a restart does.
Future<TasksNotifier> _open() async {
  final notifier = TasksNotifier();
  addTearDown(notifier.dispose);
  await pumpEventQueue();
  return notifier;
}

List<String> _ids(TasksNotifier notifier) => [
  for (final t in notifier.state) t.id,
];

List<String> _done(TasksNotifier notifier) => [
  for (final t in notifier.state)
    if (t.isDone) t.id,
];

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('changes are still there after a restart:', () {
    /// Runs [change] on a, b and c, and expects the same list before and after
    /// a restart.
    Future<TasksNotifier> after(void Function(TasksNotifier) change) async {
      _store([_task('a'), _task('b', isDone: true), _task('c')]);
      final notifier = await _open();
      change(notifier);
      await pumpEventQueue();
      final reopened = await _open();
      expect(
        [for (final t in reopened.state) t.toJson()],
        [for (final t in notifier.state) t.toJson()],
      );
      return reopened;
    }

    test('add puts the task last, with every field', () async {
      final task = Task(
        title: 'Write',
        focusSeconds: 1501,
        breakSeconds: 0,
        isDone: true,
        notes: 'Chapter "one"\nand two',
      );
      final notifier = await after((n) => n.add(task));
      expect(_ids(notifier), ['a', 'b', 'c', task.id]);
      expect(notifier.state.last.toJson(), task.toJson());
    });

    test('update changes that task alone', () async {
      final notifier = await after(
        (n) => n.update(n.state[1].copyWith(title: 'New', focusSeconds: 5)),
      );
      final task = notifier.state[1];
      expect((task.id, task.title, task.focusSeconds), ('b', 'New', 5));
      expect(task.isDone, isTrue);
      expect(notifier.state.first.title, 'Task a');
    });

    test('remove', () async {
      expect(_ids(await after((n) => n.remove('b'))), ['a', 'c']);
    });

    test('markDone keeps a done task done, toggleDone turns it back', () async {
      expect(_done(await after((n) => n.markDone('b'))), ['b']);
      expect(_done(await after((n) => n.markDone('a'))), ['a', 'b']);
      expect(_done(await after((n) => n.toggleDone('b'))), isEmpty);
    });

    test('resetDone unticks everything', () async {
      expect(_done(await after((n) => n.resetDone())), isEmpty);
    });

    // The list hands over the index as counted before the task is lifted out,
    // so dropping it last on a list of three is index 3.
    test('reorder down, up, and nowhere', () async {
      expect(_ids(await after((n) => n.reorder(0, 3))), ['b', 'c', 'a']);
      expect(_ids(await after((n) => n.reorder(0, 2))), ['b', 'a', 'c']);
      expect(_ids(await after((n) => n.reorder(2, 0))), ['c', 'a', 'b']);
      expect(_ids(await after((n) => n.reorder(1, 2))), ['a', 'b', 'c']);
    });
  });

  test('changes made before the stored tasks are in are kept', () async {
    _store([_task('a'), _task('b')]);
    final notifier = TasksNotifier()
      ..markDone('a')
      ..add(_task('c'));
    addTearDown(notifier.dispose);
    await pumpEventQueue();

    for (final n in [notifier, await _open()]) {
      expect(_ids(n), ['a', 'b', 'c']);
      expect(_done(n), ['a']);
    }
  });

  group('Task.fromJson', () {
    test('turns the minutes of an old save into seconds', () {
      final task = Task.fromJson({
        'id': 'a',
        'title': 'Old',
        'focusMinutes': 45,
        'breakMinutes': 0,
      });
      expect((task.focusSeconds, task.breakSeconds), (2700, 0));
      expect((task.isDone, task.notes), (false, ''));
    });

    test('prefers seconds when a save has both', () {
      final task = Task.fromJson({
        'id': 'a',
        'title': 'Both',
        'focusMinutes': 45,
        'focusSeconds': 90,
        'breakMinutes': 5,
        'breakSeconds': 10,
      });
      expect((task.focusSeconds, task.breakSeconds), (90, 10));
    });

    test('falls back to 25 and 5 minutes', () {
      final task = Task.fromJson({'id': 'a', 'title': 'Bare'});
      expect((task.focusSeconds, task.breakSeconds), (1500, 300));
    });
  });
}
