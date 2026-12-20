import 'package:flutter/material.dart';

const _seed = Color(0xFFD97706); // amber

/// The app's own tones, one set per brightness. Neutrals lean slightly warm so
/// they sit with the amber instead of greying it.
///
/// Both [muted] tones hold 4.5:1 against every surface in their set, and both
/// [accent] tones against the background and the card, so either can carry
/// small text there.
class _Tones {
  const _Tones({
    required this.background,
    required this.card,
    required this.chip,
    required this.track,
    required this.ink,
    required this.muted,
    required this.accent,
    required this.onAccent,
    required this.accentSoft,
    required this.onAccentSoft,
  });

  final Color background;
  final Color card;
  final Color chip;
  final Color track;
  final Color ink;
  final Color muted;
  final Color accent;
  final Color onAccent;
  final Color accentSoft;
  final Color onAccentSoft;
}

const _light = _Tones(
  background: Color(0xFFFAF9F7),
  card: Colors.white,
  chip: Color(0xFFF0EEEA),
  track: Color(0xFFE7E4DF),
  ink: Color(0xFF1C1917),
  muted: Color(0xFF6B6560),
  accent: Color(0xFFB45309),
  onAccent: Colors.white,
  accentSoft: Color(0xFFFCE8CB),
  onAccentSoft: Color(0xFF7C3A03),
);

const _dark = _Tones(
  background: Color(0xFF121110),
  card: Color(0xFF1E1C1A),
  chip: Color(0xFF2E2B28),
  track: Color(0xFF2E2B28),
  ink: Color(0xFFF5F2EE),
  muted: Color(0xFFA8A29A),
  accent: Color(0xFFF5A524),
  onAccent: Color(0xFF2A1700),
  accentSoft: Color(0xFF46300F),
  onAccentSoft: Color(0xFFFFD699),
);

/// Material tracks its body styles out, which reads as loose at the sizes used
/// here, and every unstyled Text inherits it.
const _untracked = TextStyle(letterSpacing: 0);
const _textTheme = TextTheme(
  titleLarge: _untracked,
  titleMedium: _untracked,
  titleSmall: _untracked,
  bodyLarge: _untracked,
  bodyMedium: _untracked,
  bodySmall: _untracked,
  labelLarge: _untracked,
  labelMedium: _untracked,
  labelSmall: _untracked,
);

ThemeData _build(Brightness brightness, _Tones t) => ThemeData(
      useMaterial3: true,
      textTheme: _textTheme,
      colorScheme: ColorScheme.fromSeed(
        seedColor: _seed,
        brightness: brightness,
      ).copyWith(
        primary: t.accent,
        onPrimary: t.onAccent,
        primaryContainer: t.accentSoft,
        onPrimaryContainer: t.onAccentSoft,
        secondaryContainer: t.accentSoft,
        onSecondaryContainer: t.onAccentSoft,
        surface: t.background,
        onSurface: t.ink,
        onSurfaceVariant: t.muted,
        surfaceContainerLow: t.card,
        surfaceContainer: t.card,
        surfaceContainerHigh: t.card,
        surfaceContainerHighest: t.track,
        surfaceTint: Colors.transparent,
        outlineVariant: t.track,
      ),
      scaffoldBackgroundColor: t.background,
      appBarTheme: AppBarTheme(
        backgroundColor: t.background,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleSpacing: 4,
        titleTextStyle: TextStyle(
          fontSize: 22,
          fontWeight: FontWeight.w700,
          color: t.ink,
          letterSpacing: -0.4,
        ),
      ),
      cardTheme: CardThemeData(
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        color: t.card,
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: t.card,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        elevation: 2,
        highlightElevation: 4,
        backgroundColor: t.accentSoft,
        foregroundColor: t.onAccentSoft,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: const Size.fromHeight(54),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          textStyle: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            letterSpacing: 0,
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: t.chip,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      ),
    );

final ThemeData appTheme = _build(Brightness.light, _light);

final ThemeData darkTheme = _build(Brightness.dark, _dark);
