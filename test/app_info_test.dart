import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:flowdo/screens/privacy_screen.dart';
import 'package:flowdo/screens/settings_screen.dart';
import 'package:flowdo/services/notification_service.dart';
import 'package:flowdo/theme.dart';

import 'support/notification_stub.dart';

void main() {
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    stubNotificationPlugin();
    await NotificationService.init();
  });

  tearDown(clearNotificationStub);

  testWidgets('Settings shows the version the build was made with',
      (tester) async {
    PackageInfo.setMockInitialValues(
      appName: 'Flowdo',
      packageName: 'com.wyrobowa.flowdo',
      version: '1.4.2',
      buildNumber: '17',
      buildSignature: '',
    );
    await tester.pumpWidget(ProviderScope(
      child: MaterialApp(theme: appTheme, home: const SettingsScreen()),
    ));
    await tester.pumpAndSettle();

    await tester.scrollUntilVisible(find.text('Version'), 200);
    expect(find.text('1.4.2'), findsOneWidget);
  });

  testWidgets('the privacy policy gives a contact that works', (tester) async {
    await tester.pumpWidget(
      MaterialApp(theme: appTheme, home: const PrivacyScreen()),
    );

    expect(find.textContaining('aniawyroba@gmail.com'), findsOneWidget);
    expect(find.textContaining('flowdo.app'), findsNothing);
  });
}
