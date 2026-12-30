import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'providers/extras_provider.dart';
import 'providers/features_provider.dart';
import 'providers/session_provider.dart';
import 'screens/extras_screen.dart';
import 'screens/history_screen.dart';
import 'screens/home_screen.dart';
import 'screens/mode_select_screen.dart';
import 'screens/onboarding_screen.dart';
import 'screens/privacy_screen.dart';
import 'screens/session_screen.dart';
import 'screens/settings_screen.dart';
import 'screens/splash_screen.dart';
import 'screens/timer_screen.dart';

Page<void> _slide(GoRouterState state, Widget child) => CustomTransitionPage(
      key: state.pageKey,
      child: child,
      transitionDuration: const Duration(milliseconds: 280),
      transitionsBuilder: (_, animation, _, child) {
        final slide = Tween(begin: const Offset(0.04, 0.0), end: Offset.zero)
            .chain(CurveTween(curve: Curves.easeOutCubic));
        final fade = CurveTween(curve: Curves.easeOut);
        return SlideTransition(
          position: animation.drive(slide),
          child: FadeTransition(opacity: animation.drive(fade), child: child),
        );
      },
    );

/// Where a tap on the home screen widget leads: the session if one is on, else
/// Quick timer, or the task list for someone who turned Quick timer off.
/// Without Extras the widget only offers them, so that is where it leads.
String widgetTarget(ProviderContainer container) {
  if (!container.read(extrasUnlockedProvider)) return '/extras';
  final session = container.read(sessionProvider);
  if (session != null && session.phase != SessionPhase.done) return '/session';
  return container.read(featuresProvider).timer ? '/timer' : '/tasks';
}

/// The link the widget opens, `flowdo://app/widget`. When it starts the app,
/// the splash screen has to load everything first and takes it from there.
final widgetRoute = GoRoute(
  path: '/widget',
  redirect: (context, _) => SplashScreen.finished
      ? widgetTarget(ProviderScope.containerOf(context, listen: false))
      : '/splash?from=widget',
);

final router = GoRouter(
  initialLocation: '/splash',
  routes: [
    GoRoute(path: '/splash', pageBuilder: (_, s) => _slide(s, SplashScreen(fromWidget: s.uri.queryParameters['from'] == 'widget'))),
    widgetRoute,
    GoRoute(path: '/', pageBuilder: (_, s) => _slide(s, const ModeSelectScreen())),
    GoRoute(path: '/settings', pageBuilder: (_, s) => _slide(s, const SettingsScreen())),
    GoRoute(path: '/timer', pageBuilder: (_, s) => _slide(s, const TimerScreen())),
    GoRoute(path: '/tasks', pageBuilder: (_, s) => _slide(s, const HomeScreen())),
    GoRoute(path: '/session', pageBuilder: (_, s) => _slide(s, const SessionScreen())),
    GoRoute(path: '/history', pageBuilder: (_, s) => _slide(s, const HistoryScreen())),
    GoRoute(path: '/onboarding', pageBuilder: (_, s) => _slide(s, const OnboardingScreen())),
    GoRoute(path: '/extras', pageBuilder: (_, s) => _slide(s, const ExtrasScreen())),
    GoRoute(path: '/privacy', pageBuilder: (_, s) => _slide(s, const PrivacyScreen())),
  ],
);
