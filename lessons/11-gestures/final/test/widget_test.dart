import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:gestures/main.dart';

void main() {
  testWidgets('Tapping the card shows a snack bar', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: GesturesPage()));

    await tester.tap(find.text('I have a ripple'));
    await tester.pump();
    expect(find.text('Ripple!'), findsOneWidget);
  });
}
