import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:layouts/main.dart';
import 'package:layouts/profile.dart';

void main() {
  testWidgets('ProfileHeader shows the name and stats', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(body: ProfileHeader(profile: Profile.sample())),
      ),
    );

    expect(find.text('Ada Lovelace'), findsOneWidget);
    expect(find.text('Followers'), findsOneWidget);
  });
}
