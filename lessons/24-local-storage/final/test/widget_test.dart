import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:habit_daily/main.dart';
import 'package:habit_daily/state/habit_store.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Starts the app with three saved habits.
Future<void> pumpApp(WidgetTester tester) async {
  final now = DateTime.now().toIso8601String();
  final habits = [
    for (final (name, icon) in [
      ('Drink water', 'water'),
      ('Read 20 pages', 'book'),
      ('Go for a run', 'run'),
    ])
      {
        'id': name,
        'name': name,
        'iconKey': icon,
        'createdAt': now,
        'checkIns': <String>[],
      },
  ];
  SharedPreferences.setMockInitialValues({'habits': jsonEncode(habits)});
  await tester.pumpWidget(
    ChangeNotifierProvider(
      create: (context) => HabitStore()..load(),
      child: const HabitDailyApp(),
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('home shows the habit list', (tester) async {
    await pumpApp(tester);

    expect(find.text('HabitDaily'), findsOneWidget);
    expect(find.text('Drink water'), findsOneWidget);
  });

  testWidgets('adding a habit shows it on the home page', (tester) async {
    await pumpApp(tester);

    await tester.tap(find.byIcon(Icons.add));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextFormField), 'Stretch');
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();

    expect(find.text('Stretch'), findsOneWidget);
  });

  testWidgets('checking in updates the progress', (tester) async {
    await pumpApp(tester);
    expect(find.text('0 of 3 done'), findsOneWidget);

    await tester.tap(find.byTooltip('Check in').first);
    await tester.pump();

    expect(find.text('1 of 3 done'), findsOneWidget);
    expect(find.text('1 day streak'), findsOneWidget);
  });

  testWidgets('swiping a habit deletes it', (tester) async {
    await pumpApp(tester);

    await tester.drag(find.text('Drink water'), const Offset(-500, 0));
    await tester.pumpAndSettle();

    expect(find.text('Drink water'), findsNothing);
    expect(find.text('0 of 2 done'), findsOneWidget);
  });

  testWidgets('tapping a habit edits it', (tester) async {
    await pumpApp(tester);

    await tester.tap(find.text('Drink water'));
    await tester.pumpAndSettle();
    expect(find.text('Edit habit'), findsOneWidget);
    await tester.enterText(find.byType(TextFormField), 'Drink tea');
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();

    expect(find.text('Drink tea'), findsOneWidget);
  });

  testWidgets('habits are saved and loaded again', (tester) async {
    await pumpApp(tester);
    await tester.tap(find.byTooltip('Check in').first);
    await tester.pump();

    final store = HabitStore();
    await store.load();
    expect(store.habits, hasLength(3));
    expect(store.habits.first.isDoneOn(DateTime.now()), isTrue);
  });
}
