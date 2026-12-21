import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:flowdo/main.dart';
import 'package:flowdo/widgets/compact_frame.dart';

void main() {
  Future<void> setScreen(WidgetTester tester, Size size) async {
    tester.view.physicalSize = size * 2;
    tester.view.devicePixelRatio = 2;
    addTearDown(tester.view.reset);
  }

  testWidgets('on a wide screen the app is a centred phone-width column', (
    tester,
  ) async {
    await setScreen(tester, const Size(1032, 1376)); // 13" iPad
    late Size seen;
    await tester.pumpWidget(
      MaterialApp(
        builder: (_, child) => CompactFrame(child: child!),
        home: Builder(
          builder: (context) {
            seen = MediaQuery.sizeOf(context);
            return const Scaffold(body: SizedBox.expand(key: Key('page')));
          },
        ),
      ),
    );

    final page = tester.getRect(find.byKey(const Key('page')));
    expect(page.width, CompactFrame.maxWidth);
    expect(page.center.dx, 1032 / 2);
    expect(seen, const Size(CompactFrame.maxWidth, 1376));
  });

  testWidgets('on a phone nothing changes', (tester) async {
    await setScreen(tester, const Size(402, 874));
    await tester.pumpWidget(
      MaterialApp(
        builder: (_, child) => CompactFrame(child: child!),
        home: const Scaffold(body: SizedBox.expand(key: Key('page'))),
      ),
    );

    expect(tester.getSize(find.byKey(const Key('page'))).width, 402);
    expect(tester.getTopLeft(find.byKey(const Key('page'))).dx, 0);
  });

  testWidgets('the real app uses it', (tester) async {
    SharedPreferences.setMockInitialValues({'onboarding_done': true});
    await setScreen(tester, const Size(1032, 1376));
    await tester.pumpWidget(const ProviderScope(child: FlowdoApp()));
    await tester.pump();

    expect(find.byType(CompactFrame), findsOneWidget);
    expect(
      tester.getSize(find.byType(Navigator).first).width,
      CompactFrame.maxWidth,
    );
  });
}
