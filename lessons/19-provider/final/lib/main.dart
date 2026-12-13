import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'pages/home_page.dart';
import 'state/habit_store.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => HabitStore(),
      child: const HabitDailyApp(),
    ),
  );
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
