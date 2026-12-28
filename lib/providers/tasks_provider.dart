import 'dart:convert';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/task.dart';

class TasksNotifier extends StateNotifier<List<Task>> {
  TasksNotifier() : super([]) {
    _load();
  }

  static const _key = 'tasks_v1';

  /// Changes made before the stored tasks were in, to repeat on top of them.
  /// Null once they are. A session restored on launch can tick a task before
  /// anything has shown the list.
  List<List<Task> Function(List<Task>)>? _early = [];

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    if (!mounted) return;
    final early = _early!;
    _early = null;
    final raw = prefs.getString(_key);
    if (raw != null) {
      final stored = (jsonDecode(raw) as List)
          .map((e) => Task.fromJson(e as Map<String, dynamic>))
          .toList();
      state = early.fold(stored, (tasks, change) => change(tasks));
    }
    if (early.isNotEmpty) await _save();
  }

  Future<void> _save() async {
    final data = jsonEncode(state.map((t) => t.toJson()).toList());
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_key, data);
  }

  void _change(List<Task> Function(List<Task> tasks) change) {
    state = change(state);
    if (_early case final early?) {
      early.add(change);
    } else {
      _save();
    }
  }

  void add(Task task) => _change((tasks) => [...tasks, task]);

  void update(Task task) =>
      _change((tasks) => [for (final t in tasks) t.id == task.id ? task : t]);

  void remove(String id) =>
      _change((tasks) => tasks.where((t) => t.id != id).toList());

  void reorder(int oldIndex, int newIndex) => _change((tasks) {
    final list = [...tasks];
    final item = list.removeAt(oldIndex);
    list.insert(newIndex > oldIndex ? newIndex - 1 : newIndex, item);
    return list;
  });

  void resetDone() =>
      _change((tasks) => [for (final t in tasks) t.copyWith(isDone: false)]);

  void markDone(String id) => _change(
    (tasks) => [
      for (final t in tasks) t.id == id ? t.copyWith(isDone: true) : t,
    ],
  );

  void toggleDone(String id) => _change(
    (tasks) => [
      for (final t in tasks) t.id == id ? t.copyWith(isDone: !t.isDone) : t,
    ],
  );
}

final tasksProvider = StateNotifierProvider<TasksNotifier, List<Task>>(
  (ref) => TasksNotifier(),
);

final pendingTasksProvider = Provider<List<Task>>((ref) {
  return ref.watch(tasksProvider).where((t) => !t.isDone).toList();
});
