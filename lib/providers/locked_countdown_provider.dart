import 'package:flutter_riverpod/legacy.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Whether the last seconds also tick with the app hidden or the phone locked.
/// Off by default, as each time needs a message on the lock screen.
class LockedCountdownNotifier extends StateNotifier<bool> {
  LockedCountdownNotifier() : super(false) {
    _load();
  }

  static const _key = 'locked_countdown';

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    if (!mounted) return;
    state = prefs.getBool(_key) ?? false;
  }

  Future<void> set(bool value) async {
    state = value;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_key, value);
  }
}

final lockedCountdownProvider =
    StateNotifierProvider<LockedCountdownNotifier, bool>(
  (ref) => LockedCountdownNotifier(),
);
