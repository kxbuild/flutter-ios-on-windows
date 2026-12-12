import 'package:flutter/material.dart';

import 'pages/home_page.dart';

void main() {
  runApp(const HabitDailyApp());
}

class HabitDailyApp extends StatelessWidget {
  const HabitDailyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'HabitDaily',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
      ),
      home: const HomePage(),
    );
  }
}
