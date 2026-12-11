import 'package:flutter_test/flutter_test.dart';

import 'package:habit_daily/main.dart';

void main() {
  testWidgets('home shows the habit list', (tester) async {
    await tester.pumpWidget(const HabitDailyApp());

    expect(find.text('HabitDaily'), findsOneWidget);
    expect(find.text('Drink water'), findsOneWidget);
  });
}
