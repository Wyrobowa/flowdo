import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'providers/defaults_provider.dart';
import 'providers/theme_provider.dart';
import 'router.dart';
import 'theme.dart';
import 'widgets/compact_frame.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await loadPreferences();
  runApp(const ProviderScope(child: FlowdoApp()));
}

class FlowdoApp extends ConsumerWidget {
  const FlowdoApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeModeProvider);
    return MaterialApp.router(
      title: 'Flowdo',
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
