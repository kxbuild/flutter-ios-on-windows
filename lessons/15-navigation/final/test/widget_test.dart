import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:contacts/main.dart';

void main() {
  testWidgets('The star button shows favorites only', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: ContactsPage()));
    expect(find.text('Contact 1'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.star_border));
    await tester.pump();
    expect(find.text('Contact 1'), findsNothing);
    expect(find.text('Contact 3'), findsOneWidget);
    expect(find.text('Showing 10 favorites'), findsOneWidget);
  });

  testWidgets('A new contact comes back from the add page', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: ContactsPage()));

    await tester.tap(find.byIcon(Icons.add));
    await tester.pumpAndSettle();
    await tester.enterText(find.widgetWithText(TextFormField, 'Name'), 'Zoe');
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Phone'),
      '555 2000',
    );
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();
    expect(find.text('Zoe'), findsOneWidget);

    await tester.tap(find.text('Zoe'));
    await tester.pumpAndSettle();
    expect(find.text('555 2000'), findsOneWidget);
  });
}
