import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'defaults_provider.dart';

/// The language the user picked in Flowdo, or null to follow the phone.
class AppLocaleNotifier extends StateNotifier<Locale?> {
  AppLocaleNotifier() : super(_read(preloadedPreferences)) {
    if (preloadedPreferences == null) _load();
  }

  static const _key = 'app_language';

  static Locale? _read(SharedPreferences? prefs) {
    final code = prefs?.getString(_key);
    return code == null ? null : Locale(code);
  }

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    if (!mounted) return;
    state = _read(prefs);
  }

  Future<void> set(Locale? locale) async {
    state = locale;
    final prefs = await SharedPreferences.getInstance();
    if (locale == null) {
      await prefs.remove(_key);
    } else {
      await prefs.setString(_key, locale.languageCode);
    }
  }
}

final appLocaleProvider = StateNotifierProvider<AppLocaleNotifier, Locale?>(
  (ref) => AppLocaleNotifier(),
);
