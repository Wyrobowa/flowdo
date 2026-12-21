import 'package:flutter/widgets.dart';

import 'app_localizations.dart';

export 'app_localizations.dart';

/// The languages Flowdo speaks, English first: Flutter shows the first one
/// on a device set to none of them, and the generated list is alphabetical,
/// which would make that German.
final appLocales = [
  const Locale('en'),
  ...AppLocalizations.supportedLocales.where((l) => l.languageCode != 'en'),
];

extension L10nContext on BuildContext {
  /// The app's text in the user's language. Falls back to English where no
  /// localizations are in scope, as in widget tests that build a bare app.
  AppLocalizations get l =>
      AppLocalizations.of(this) ?? lookupAppLocalizations(const Locale('en'));
}

/// The app's text for code that has no [BuildContext], such as alerts:
/// the first of the device's languages that Flowdo has, otherwise English.
AppLocalizations deviceL10n() {
  final supported = AppLocalizations.supportedLocales
      .map((l) => l.languageCode)
      .toSet();
  final match = WidgetsBinding.instance.platformDispatcher.locales
      .where((l) => supported.contains(l.languageCode))
      .firstOrNull;
  return lookupAppLocalizations(match ?? const Locale('en'));
}
