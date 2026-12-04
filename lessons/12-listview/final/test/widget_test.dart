import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:contacts/main.dart';

void main() {
  testWidgets('The list shows the first contacts', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: ContactsPage()));

    expect(find.text('Contact 1'), findsOneWidget);
    expect(find.text('Contact 100'), findsNothing);
  });
}
