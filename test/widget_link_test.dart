import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:flowdo/main.dart';
import 'package:flowdo/models/task.dart';
import 'package:flowdo/providers/defaults_provider.dart';
import 'package:flowdo/providers/session_provider.dart';
import 'package:flowdo/router.dart';
import 'package:flowdo/screens/session_screen.dart';
import 'package:flowdo/screens/splash_screen.dart';
import 'package:flowdo/screens/timer_screen.dart';

import 'support/notification_stub.dart';

/// The link the widget opens, arriving the way the phone delivers it.
void main() {
  final link = Uri.parse('flowdo://app/widget');

  setUp(() async {
    stubNotificationPlugin();
    SharedPreferences.setMockInitialValues({
      'sounds_enabled': false,
      'notifications_enabled': false,
      'extras_unlocked': true,
    });
    await loadPreferences();
  });

  tearDown(() {
    SplashScreen.finished = false;
    SplashScreen.widgetTapped = false;
    clearNotificationStub();
  });

  Future<void> open(WidgetTester tester) async {
    await tester.pumpWidget(
      ProviderScope(child: MaterialApp.router(routerConfig: router)),
    );
    await tester.binding.handlePushRoute(link.toString());
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
  }

  testWidgets('waits for the splash screen when it starts the app', (
    tester,
  ) async {
    router.go('/privacy');
    await open(tester);
    expect(
      tester.widget<SplashScreen>(find.byType(SplashScreen)).fromWidget,
      isTrue,
    );
  });

  testWidgets('a tap before the first screen is not lost', (tester) async {
    final observer = EarlyWidgetTap();
    tester.binding.addObserver(observer);
    addTearDown(() => tester.binding.removeObserver(observer));

    await tester.binding.handlePushRoute('flowdo://app/privacy');
    expect(SplashScreen.widgetTapped, isFalse);
    await tester.binding.handlePushRoute(link.toString());
    expect(SplashScreen.widgetTapped, isTrue);
  });

  testWidgets('opens Quick timer, or the session that is on', (tester) async {
    SplashScreen.finished = true;
    router.go('/');
    await open(tester);
    expect(find.byType(TimerScreen), findsOneWidget);

    final session = ProviderScope.containerOf(
      tester.element(find.byType(TimerScreen)),
    ).read(sessionProvider.notifier);
    session.start([Task(title: 'Write', focusSeconds: 600)]);
    await tester.binding.handlePushRoute(link.toString());
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    expect(find.byType(SessionScreen), findsOneWidget);

    session.stop();
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
  });
}
