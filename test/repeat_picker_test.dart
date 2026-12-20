import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flowdo/widgets/repeat_picker.dart';

Widget _host(int initial, ValueChanged<int> onChanged, {int max = 12}) =>
    MaterialApp(
      home: Scaffold(
        body: RepeatPicker(initial: initial, max: max, onChanged: onChanged),
      ),
    );

void main() {
  testWidgets('steps the count both ways and reports it', (tester) async {
    final reported = <int>[];
    await tester.pumpWidget(_host(3, reported.add));
    expect(find.text('3'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.add_rounded));
    await tester.pump();
    expect(find.text('4'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.remove_rounded));
    await tester.tap(find.byIcon(Icons.remove_rounded));
    await tester.pump();
    expect(find.text('2'), findsOneWidget);
    expect(reported, [4, 3, 2]);
  });

  testWidgets('stays one row high', (tester) async {
    await tester.pumpWidget(_host(3, (_) {}));
    expect(tester.getSize(find.byType(RepeatPicker)).height, 48);

    await tester.tap(find.text('3'));
    await tester.tap(find.byIcon(Icons.add_rounded));
    await tester.pumpAndSettle();
    expect(tester.getSize(find.byType(RepeatPicker)).height, 48);
  });

  testWidgets('stops at 1 and at max', (tester) async {
    final reported = <int>[];
    await tester.pumpWidget(_host(1, reported.add, max: 2));

    await tester.tap(find.byIcon(Icons.remove_rounded));
    await tester.pump();
    expect(reported, isEmpty);

    await tester.tap(find.byIcon(Icons.add_rounded));
    await tester.pump();
    await tester.tap(find.byIcon(Icons.add_rounded));
    await tester.pump();
    expect(reported, [2]);
  });
}
