import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:flowdo/extensions.dart';
import 'package:flowdo/models/task.dart';
import 'package:flowdo/providers/defaults_provider.dart';
import 'package:flowdo/providers/session_provider.dart';
import 'package:flowdo/screens/history_screen.dart';
import 'package:flowdo/screens/home_screen.dart';
import 'package:flowdo/screens/session_screen.dart';
import 'package:flowdo/screens/settings_screen.dart';
import 'package:flowdo/screens/timer_screen.dart';
import 'package:flowdo/services/notification_service.dart';
import 'package:flowdo/theme.dart';

import 'support/contrast.dart';
import 'support/notification_stub.dart';

void main() {
  setUp(() async {
    SharedPreferences.setMockInitialValues({
      'tasks_v1': jsonEncode([
        Task(title: 'Write the report', focusSeconds: 1500).toJson(),
      ]),
    });
    await loadPreferences();
    stubNotificationPlugin();
    await NotificationService.init();
  });

  tearDown(clearNotificationStub);

  for (final (name, theme) in [('light', appTheme), ('dark', darkTheme)]) {
    testWidgets('text tones clear 4.5:1 in the $name theme', (tester) async {
      late BuildContext context;
      await tester.pumpWidget(
        MaterialApp(
          theme: theme,
          home: Builder(
            builder: (c) {
              context = c;
              return const SizedBox();
            },
          ),
        ),
      );
      final background = theme.scaffoldBackgroundColor;
      for (final surface in [
        background,
        context.cardSurface,
        context.chipSurface,
      ]) {
        expect(
          contrastRatio(context.mutedText, surface),
          greaterThanOrEqualTo(4.5),
        );
      }
      for (final accent in [context.focusColor, context.breakColor]) {
        expect(contrastRatio(accent, background), greaterThanOrEqualTo(4.5));
      }
      final cs = theme.colorScheme;
      expect(
        contrastRatio(cs.primary, cs.onPrimary),
        greaterThanOrEqualTo(4.5),
      );
    });
  }

  group('the system back gesture', () {
    Future<GoRouter> pumpAt(WidgetTester tester, String location) async {
      final router = GoRouter(
        initialLocation: location,
        routes: [
          GoRoute(path: '/', builder: (_, _) => const Scaffold()),
          GoRoute(path: '/timer', builder: (_, _) => const TimerScreen()),
          GoRoute(path: '/tasks', builder: (_, _) => const HomeScreen()),
          GoRoute(path: '/settings', builder: (_, _) => const SettingsScreen()),
          GoRoute(path: '/history', builder: (_, _) => const HistoryScreen()),
        ],
      );
      await tester.pumpWidget(
        ProviderScope(
          child: MaterialApp.router(theme: appTheme, routerConfig: router),
        ),
      );
      await tester.pumpAndSettle();
      return router;
    }

    for (final (from, to) in [
      ('/timer', '/'),
      ('/tasks', '/'),
      ('/settings', '/'),
      ('/history', '/settings'),
    ]) {
      testWidgets('goes from $from to $to', (tester) async {
        final router = await pumpAt(tester, from);
        await tester.binding.handlePopRoute();
        await tester.pumpAndSettle();
        expect(router.state.uri.toString(), to);
      });
    }
  });

  testWidgets('the add sheet scrolls on a short screen with the keyboard up', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(320, 568) * 2;
    tester.view.devicePixelRatio = 2;
    tester.view.viewInsets = const FakeViewPadding(bottom: 250 * 2);
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      ProviderScope(
        child: MaterialApp(theme: appTheme, home: const HomeScreen()),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Add task'));
    await tester.pumpAndSettle();

    expect(find.text('New task'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('the ring stays put and hours are shown as hours', (
    tester,
  ) async {
    final container = ProviderContainer();
    final notifier = container.read(sessionProvider.notifier);
    notifier.start([
      Task(title: 'Deep work', focusSeconds: 5400, breakSeconds: 300),
      Task(title: 'Wrap up', focusSeconds: 600),
    ]);
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: MaterialApp(theme: appTheme, home: const SessionScreen()),
      ),
    );
    await tester.pump(const Duration(milliseconds: 400));

    expect(find.text('1:30:00'), findsOneWidget);
    final before = tester.getCenter(find.text('1:30:00'));

    notifier.skip();
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));

    expect(find.text('Next: Wrap up'), findsOneWidget);
    expect(tester.getCenter(find.text('05:00')).dy, closeTo(before.dy, 1));

    container.dispose();
  });
}
