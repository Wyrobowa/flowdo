import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'l10n/l10n.dart';
import 'providers/defaults_provider.dart';
import 'providers/locale_provider.dart';
import 'providers/theme_provider.dart';
import 'router.dart';
import 'screens/splash_screen.dart';
import 'theme.dart';
import 'widgets/compact_frame.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized().addObserver(EarlyWidgetTap());
  await loadPreferences();
  runApp(const ProviderScope(child: FlowdoApp()));
}

/// Notices a tap on the home screen widget that arrives before the router is
/// there to hear it. Android does that when it had closed the app in the
/// background: it restores the app first and passes the tap on straight after.
class EarlyWidgetTap with WidgetsBindingObserver {
  @override
  Future<bool> didPushRouteInformation(RouteInformation information) async {
    if (!SplashScreen.finished && information.uri.path == widgetRoute.path) {
      SplashScreen.widgetTapped = true;
    }
    // Leaves the link to the router, if it is listening.
    return false;
  }
}

class FlowdoApp extends ConsumerWidget {
  const FlowdoApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeModeProvider);
    return MaterialApp.router(
      title: 'Flowdo',
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: appLocales,
      // Null follows the phone; set from the language picker.
      locale: ref.watch(appLocaleProvider),
      theme: appTheme,
      darkTheme: darkTheme,
      themeMode: themeMode,
      routerConfig: router,
      debugShowCheckedModeBanner: false,
      // Screens without an app bar have nothing else to keep the status bar
      // icons legible when the theme changes.
      builder: (context, child) => AnnotatedRegion<SystemUiOverlayStyle>(
        value: Theme.of(context).brightness == Brightness.dark
            ? SystemUiOverlayStyle.light
            : SystemUiOverlayStyle.dark,
        child: CompactFrame(child: child!),
      ),
    );
  }
}
