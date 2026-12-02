import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:profile_card/main.dart';

void main() {
  testWidgets('Tapping like toggles the count', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: Scaffold(body: ProfileCard())),
    );
    expect(find.text('41 likes'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.favorite_border));
    await tester.pump();
    expect(find.text('42 likes'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.favorite));
    await tester.pump();
    expect(find.text('41 likes'), findsOneWidget);
  });
}
