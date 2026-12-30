import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../theme.dart';
import 'defaults_provider.dart';
import 'extras_provider.dart';

class ThemeModeNotifier extends StateNotifier<ThemeMode> {
  ThemeModeNotifier() : super(ThemeMode.system) {
    _load();
  }

  static const _key = 'theme_mode';

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    if (!mounted) return;
    final saved = prefs.getString(_key);
    if (saved != null) {
      state = ThemeMode.values.firstWhere(
        (m) => m.name == saved,
        orElse: () => ThemeMode.system,
      );
    }
  }

  Future<void> set(ThemeMode mode) async {
    state = mode;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_key, mode.name);
  }
}

final themeModeProvider =
    StateNotifierProvider<ThemeModeNotifier, ThemeMode>(
  (ref) => ThemeModeNotifier(),
);

class ChosenPaletteNotifier extends StateNotifier<AppPalette> {
  ChosenPaletteNotifier() : super(_read(preloadedPreferences)) {
    if (preloadedPreferences == null) _load();
  }

  static const _key = 'palette';

  static AppPalette _read(SharedPreferences? prefs) =>
      AppPalette.values.asNameMap()[prefs?.getString(_key)] ??
      AppPalette.amber;

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    if (mounted) state = _read(prefs);
  }

  Future<void> set(AppPalette palette) async {
    state = palette;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_key, palette.name);
  }
}

final chosenPaletteProvider =
    StateNotifierProvider<ChosenPaletteNotifier, AppPalette>(
  (ref) => ChosenPaletteNotifier(),
);

/// The palette the app is drawn in: the chosen one, or amber without Extras.
final paletteProvider = Provider<AppPalette>(
  (ref) => ref.watch(extrasUnlockedProvider)
      ? ref.watch(chosenPaletteProvider)
      : AppPalette.amber,
);
