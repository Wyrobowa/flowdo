import 'dart:math';
import 'package:flutter/material.dart';
import 'l10n/app_localizations.dart';

extension DurationFormat on Duration {
  /// e.g. "25m", "1h 5m", "1m 30s", "90s", in the user's language.
  String pretty(AppLocalizations l) {
    final h = inHours;
    final m = inMinutes.remainder(60);
    final s = inSeconds.remainder(60);
    if (h > 0 && m > 0) return l.durHoursMinutes(h, m);
    if (h > 0) return l.durHours(h);
    if (s > 0 && m > 0) return l.durMinutesSeconds(m, s);
    if (s > 0) return l.durSeconds(s);
    return l.durMinutes(m);
  }
}

extension AppTheme on BuildContext {
  bool get _isDark => Theme.of(this).brightness == Brightness.dark;

  ColorScheme get _scheme => Theme.of(this).colorScheme;

  Color get chipSurface =>
      Theme.of(this).inputDecorationTheme.fillColor ?? _scheme.surfaceContainer;

  Color get trackSurface => _scheme.surfaceContainerHighest;

  Color get cardSurface => _scheme.surfaceContainer;

  /// Secondary text: quieter than the ink, still 4.5:1 on every surface.
  Color get mutedText => _scheme.onSurfaceVariant;

  /// The hue a running session is drawn in. Focus keeps the app's amber;
  /// break takes a cooler teal so the phase reads without reading the label.
  ///
  /// Both break tones are chosen against two limits: they fill the 72pt Pause
  /// button, whose glyph is derived from the fill so the mark clears 3:1
  /// either way, and they are also drawn as small text on the scaffold
  /// (5.2:1 on the light background, 7.6:1 on the dark one, over the 4.5:1
  /// asked of text). One
  /// tone cannot do both on both backgrounds, hence the pair.
  Color get focusColor => _scheme.primary;

  Color get breakColor =>
      _isDark ? const Color(0xFF14B8A6) : const Color(0xFF0F766E);
}

/// The ink a filled control draws on top of a fill of this colour: whichever
/// of the app's two inks the fill contrasts with more.
///
/// A filled control takes its fill from the phase, and the phase colours are
/// not all in the `ColorScheme` — the break tone is ours — so no
/// `onPrimary`-style token covers every fill. Reading the ink off the fill
/// does, whatever the fill and whoever adds it: the worse of the two inks is
/// never chosen, which holds the mark at 4.3:1 or better across the whole
/// colour space, over the 3:1 asked of a non-text mark.
///
/// `ThemeData.estimateBrightnessForColor` will not do here. It biases towards
/// white past the point where white stops being the better ink — its own
/// comment says as much — and leaves mid-toned fills at 2.7:1.
extension OnFill on Color {
  Color get onFill => _contrast(this, Colors.white) >= _contrast(this, _ink)
      ? Colors.white
      : _ink;
}

/// The near-black the light theme sets its headings in.
const _ink = Color(0xFF111111);

/// The WCAG contrast ratio between two opaque colours.
double _contrast(Color a, Color b) {
  final one = a.computeLuminance();
  final other = b.computeLuminance();
  return (max(one, other) + 0.05) / (min(one, other) + 0.05);
}
