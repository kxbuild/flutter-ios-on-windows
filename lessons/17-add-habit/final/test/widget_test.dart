import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:habit_daily/main.dart';

void main() {
  testWidgets('home shows the habit list', (tester) async {
    await tester.pumpWidget(const HabitDailyApp());

    expect(find.text('HabitDaily'), findsOneWidget);
    expect(find.text('Drink water'), findsOneWidget);
  });

  testWidgets('adding a habit shows it on the home page', (tester) async {
    await tester.pumpWidget(const HabitDailyApp());

    await tester.tap(find.byIcon(Icons.add));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextFormField), 'Stretch');
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();

    expect(find.text('Stretch'), findsOneWidget);
  });
}
