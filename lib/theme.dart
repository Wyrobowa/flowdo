import 'package:flutter/material.dart';

/// The colour the app is drawn in. Amber is Flowdo's own; the rest come with
/// Extras. All of them stay clear of the teal that marks a break.
enum AppPalette {
  amber(seed: Color(0xFFD97706), light: _light, dark: _dark),
  violet(
    seed: Color(0xFF7C3AED),
    light: _Accents(
      accent: Color(0xFF6D28D9),
      onAccent: Colors.white,
      soft: Color(0xFFEBE1FE),
      onSoft: Color(0xFF4C1D95),
    ),
    dark: _Accents(
      accent: Color(0xFFB29AFB),
      onAccent: Color(0xFF1E0A45),
      soft: Color(0xFF382466),
      onSoft: Color(0xFFDDD0FF),
    ),
  ),
  rose(
    seed: Color(0xFFDB2777),
    light: _Accents(
      accent: Color(0xFFBE185D),
      onAccent: Colors.white,
      soft: Color(0xFFFCE0EA),
      onSoft: Color(0xFF831843),
    ),
    dark: _Accents(
      accent: Color(0xFFF584BA),
      onAccent: Color(0xFF3D0620),
      soft: Color(0xFF551B38),
      onSoft: Color(0xFFFFCDE3),
    ),
  ),
  blue(
    seed: Color(0xFF2563EB),
    light: _Accents(
      accent: Color(0xFF1D4ED8),
      onAccent: Colors.white,
      soft: Color(0xFFDDE7FE),
      onSoft: Color(0xFF1E3A8A),
    ),
    dark: _Accents(
      accent: Color(0xFF7FAAFF),
      onAccent: Color(0xFF071C47),
      soft: Color(0xFF1D3159),
      onSoft: Color(0xFFCFDFFF),
    ),
  );

  const AppPalette({
    required this.seed,
    required _Accents light,
    required _Accents dark,
  }) : _lightAccents = light,
       _darkAccents = dark;

  final Color seed;
  final _Accents _lightAccents;
  final _Accents _darkAccents;

  ThemeData get light => _build(Brightness.light, _lightTones, this);
  ThemeData get dark => _build(Brightness.dark, _darkTones, this);

  /// What stands for this palette in the picker.
  Color swatch(Brightness brightness) => _accents(brightness).accent;

  _Accents _accents(Brightness brightness) =>
      brightness == Brightness.light ? _lightAccents : _darkAccents;
}

/// The tones a palette changes, one set per brightness.
class _Accents {
  const _Accents({
    required this.accent,
    required this.onAccent,
    required this.soft,
    required this.onSoft,
  });

  final Color accent;
  final Color onAccent;
  final Color soft;
  final Color onSoft;
}

/// The app's own tones, one set per brightness. Neutrals lean slightly warm so
/// they sit with the amber instead of greying it.
///
/// Both [muted] tones hold 4.5:1 against every surface in their set. So does
/// every palette's accent against the background and the card, so either can
/// carry small text there.
class _Tones {
  const _Tones({
    required this.background,
    required this.card,
    required this.chip,
    required this.track,
    required this.ink,
    required this.muted,
  });

  final Color background;
  final Color card;
  final Color chip;
  final Color track;
  final Color ink;
  final Color muted;
}

const _light = _Accents(
  accent: Color(0xFFB45309),
  onAccent: Colors.white,
  soft: Color(0xFFFCE8CB),
  onSoft: Color(0xFF7C3A03),
);

const _dark = _Accents(
  accent: Color(0xFFF5A524),
  onAccent: Color(0xFF2A1700),
  soft: Color(0xFF46300F),
  onSoft: Color(0xFFFFD699),
);

const _lightTones = _Tones(
  background: Color(0xFFFAF9F7),
  card: Colors.white,
  chip: Color(0xFFF0EEEA),
  track: Color(0xFFE7E4DF),
  ink: Color(0xFF1C1917),
  muted: Color(0xFF6B6560),
);

const _darkTones = _Tones(
  background: Color(0xFF121110),
  card: Color(0xFF1E1C1A),
  chip: Color(0xFF2E2B28),
  track: Color(0xFF2E2B28),
  ink: Color(0xFFF5F2EE),
  muted: Color(0xFFA8A29A),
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

ThemeData _build(Brightness brightness, _Tones t, AppPalette palette) {
  final a = palette._accents(brightness);
  return ThemeData(
    useMaterial3: true,
    textTheme: _textTheme,
    colorScheme:
        ColorScheme.fromSeed(
          seedColor: palette.seed,
          brightness: brightness,
        ).copyWith(
          primary: a.accent,
          onPrimary: a.onAccent,
          primaryContainer: a.soft,
          onPrimaryContainer: a.onSoft,
          secondaryContainer: a.soft,
          onSecondaryContainer: a.onSoft,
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
      backgroundColor: a.soft,
      foregroundColor: a.onSoft,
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
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
    ),
  );
}

final ThemeData appTheme = AppPalette.amber.light;

final ThemeData darkTheme = AppPalette.amber.dark;
