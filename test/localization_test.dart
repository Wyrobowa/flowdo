import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:flowdo/extensions.dart';
import 'package:flowdo/main.dart';
import 'package:flowdo/l10n/l10n.dart';
import 'package:flowdo/models/task.dart';
import 'package:flowdo/providers/defaults_provider.dart';
import 'package:flowdo/providers/extras_provider.dart';
import 'package:flowdo/providers/locale_provider.dart';
import 'package:flowdo/router.dart';
import 'package:flowdo/providers/session_provider.dart';
import 'package:flowdo/screens/extras_screen.dart';
import 'package:flowdo/screens/history_screen.dart';
import 'package:flowdo/screens/home_screen.dart';
import 'package:flowdo/screens/mode_select_screen.dart';
import 'package:flowdo/screens/onboarding_screen.dart';
import 'package:flowdo/screens/privacy_screen.dart';
import 'package:flowdo/screens/session_screen.dart';
import 'package:flowdo/screens/settings_screen.dart';
import 'package:flowdo/screens/timer_screen.dart';
import 'package:flowdo/services/notification_service.dart';
import 'package:flowdo/theme.dart';

import 'support/notification_stub.dart';

/// Hosts [child] in an app that follows [appLocaleProvider], as FlowdoApp
/// does, without FlowdoApp's router.
class _Host extends ConsumerWidget {
  const _Host(this.child);

  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) => MaterialApp(
    locale: ref.watch(appLocaleProvider),
    localizationsDelegates: const [
      AppLocalizations.delegate,
      GlobalMaterialLocalizations.delegate,
      GlobalWidgetsLocalizations.delegate,
      GlobalCupertinoLocalizations.delegate,
    ],
    supportedLocales: appLocales,
    home: child,
  );
}

Set<String> _keys(String path) =>
    (jsonDecode(File(path).readAsStringSync()) as Map<String, dynamic>).keys
        .where((k) => !k.startsWith('@'))
        .toSet();

void main() {
  test('the app speaks eleven languages', () {
    expect(
      AppLocalizations.supportedLocales.map((l) => l.languageCode).toSet(),
      {'en', 'pl', 'de', 'fr', 'es', 'pt', 'it', 'nl', 'ja', 'ko', 'zh'},
    );
  });

  test('every language has every string', () {
    final english = _keys('lib/l10n/app_en.arb');
    for (final locale in AppLocalizations.supportedLocales) {
      expect(
        _keys('lib/l10n/app_${locale.languageCode}.arb'),
        english,
        reason: '$locale',
      );
    }
  });

  test('Polish counts take the Polish plural forms', () {
    final l = lookupAppLocalizations(const Locale('pl'));
    expect(l.taskCount(1), '1 zadanie');
    expect(l.taskCount(2), '2 zadania');
    expect(l.taskCount(5), '5 zadań');
    expect(l.taskCount(12), '12 zadań');
    expect(l.taskCount(22), '22 zadania');
    expect(l.sessionCount(3), '3 sesje');
  });

  test('durations are written the local way', () {
    const d = Duration(minutes: 100);
    expect(d.pretty(lookupAppLocalizations(const Locale('en'))), '1h 40m');
    expect(d.pretty(lookupAppLocalizations(const Locale('de'))), '1 h 40 min');
    expect(d.pretty(lookupAppLocalizations(const Locale('ja'))), '1時間40分');
  });

  testWidgets('alerts follow the device language, English if unsupported', (
    tester,
  ) async {
    addTearDown(tester.platformDispatcher.clearLocalesTestValue);

    tester.platformDispatcher.localesTestValue = const [Locale('de', 'AT')];
    expect(deviceL10n().alertBreakOver, 'Pause vorbei!');

    tester.platformDispatcher.localesTestValue = const [
      Locale('sv'),
      Locale('fr'),
    ];
    expect(deviceL10n().alertBreakOver, 'Fin de la pause !');

    tester.platformDispatcher.localesTestValue = const [Locale('sv')];
    expect(deviceL10n().alertBreakOver, 'Break over!');
  });

  for (final (device, shown) in [
    (const Locale('pl', 'PL'), 'pl'),
    (const Locale('pt', 'BR'), 'pt'),
    (const Locale('zh', 'Hans'), 'zh'),
    (const Locale('sv', 'SE'), 'en'),
  ]) {
    testWidgets('a phone set to $device gets the app in $shown', (
      tester,
    ) async {
      addTearDown(tester.platformDispatcher.clearLocalesTestValue);
      tester.platformDispatcher.localesTestValue = [device];
      SharedPreferences.setMockInitialValues({'onboarding_done': true});
      await tester.pumpWidget(const ProviderScope(child: FlowdoApp()));
      await tester.pump();

      final context = tester.element(find.byType(Navigator).first);
      expect(Localizations.localeOf(context).languageCode, shown);
    });
  }

  test('alerts use the language picked in the app over the phone\'s', () {
    expect(deviceL10n(const Locale('ja')).alertBreakOver, '休憩終了！');
  });

  group('picking a language', () {
    setUp(() async {
      SharedPreferences.setMockInitialValues({});
      await loadPreferences();
      stubNotificationPlugin();
      await NotificationService.init();
    });

    tearDown(clearNotificationStub);

    testWidgets('on the first onboarding page switches the whole app', (
      tester,
    ) async {
      addTearDown(tester.platformDispatcher.clearLocalesTestValue);
      tester.platformDispatcher.localesTestValue = const [Locale('en', 'US')];
      await tester.pumpWidget(
        const ProviderScope(child: _Host(OnboardingScreen())),
      );
      await tester.pumpAndSettle();
      expect(find.text('Focus without distraction'), findsOneWidget);

      await tester.tap(find.text('English'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Deutsch'));
      await tester.pumpAndSettle();

      expect(find.text('Fokus ohne Ablenkung'), findsOneWidget);
      expect(find.text('Deutsch'), findsOneWidget);
      final prefs = await SharedPreferences.getInstance();
      expect(prefs.getString('app_language'), 'de');
    });

    testWidgets('in Settings, and "same as phone" goes back to the phone', (
      tester,
    ) async {
      addTearDown(tester.platformDispatcher.clearLocalesTestValue);
      tester.platformDispatcher.localesTestValue = const [Locale('fr', 'FR')];
      SharedPreferences.setMockInitialValues({
        'onboarding_done': true,
        'app_language': 'pl',
      });
      await loadPreferences();
      await tester.pumpWidget(const ProviderScope(child: FlowdoApp()));
      router.go('/settings');
      await tester.pumpAndSettle();

      expect(find.text('Ustawienia'), findsOneWidget);
      expect(find.text('Polski'), findsOneWidget);

      await tester.tap(find.text('Język'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Jak w telefonie'));
      await tester.pumpAndSettle();

      expect(find.text('Réglages'), findsOneWidget);
      expect(find.text('Comme le téléphone'), findsOneWidget);
      final prefs = await SharedPreferences.getInstance();
      expect(prefs.getString('app_language'), isNull);
    });
  });

  group('no screen overflows on a small phone', () {
    setUp(() async {
      SharedPreferences.setMockInitialValues({
        'tasks_v1': jsonEncode([
          Task(
            title: 'Write the quarterly report',
            focusSeconds: 5400,
            breakSeconds: 300,
          ).toJson(),
          Task(title: 'Inbox', focusSeconds: 900).toJson(),
        ]),
      });
      await loadPreferences();
      stubNotificationPlugin();
      await NotificationService.init();
    });

    tearDown(clearNotificationStub);

    final screens = <String, Widget>{
      'mode select': const ModeSelectScreen(),
      'onboarding': const OnboardingScreen(),
      'tasks': const HomeScreen(),
      'quick timer': const TimerScreen(),
      'session': const SessionScreen(),
      'settings': const SettingsScreen(),
      'history': const HistoryScreen(),
      'privacy': const PrivacyScreen(),
      'extras': const ExtrasScreen(),
    };

    for (final locale in AppLocalizations.supportedLocales) {
      testWidgets('in $locale', (tester) async {
        // iPhone SE: the narrowest phone the app supports.
        tester.view.physicalSize = const Size(375, 667) * 2;
        tester.view.devicePixelRatio = 2;
        addTearDown(tester.view.reset);

        for (final MapEntry(key: name, value: screen) in screens.entries) {
          final container = ProviderContainer(
            overrides: [storeProvider.overrideWithValue(null)],
          );
          if (screen is SessionScreen) {
            container.read(sessionProvider.notifier).start([
              Task(title: 'Write the quarterly report', focusSeconds: 5400),
              Task(title: 'Inbox', focusSeconds: 900),
            ]);
          }
          await tester.pumpWidget(
            UncontrolledProviderScope(
              container: container,
              child: MaterialApp(
                key: ValueKey(name),
                theme: appTheme,
                locale: locale,
                localizationsDelegates: const [
                  AppLocalizations.delegate,
                  GlobalMaterialLocalizations.delegate,
                  GlobalWidgetsLocalizations.delegate,
                  GlobalCupertinoLocalizations.delegate,
                ],
                supportedLocales: AppLocalizations.supportedLocales,
                home: screen,
              ),
            ),
          );
          await tester.pump(const Duration(milliseconds: 600));
          expect(tester.takeException(), isNull, reason: '$name in $locale');
          await tester.pumpWidget(const SizedBox());
          container.dispose();
        }
      });
    }
  });
}
