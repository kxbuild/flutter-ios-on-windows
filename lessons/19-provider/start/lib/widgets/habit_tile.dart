import 'package:flutter/material.dart';

import '../models/habit.dart';

class HabitTile extends StatelessWidget {
  const HabitTile({super.key, required this.habit, required this.onCheckIn});

  final Habit habit;
  final VoidCallback onCheckIn;

  @override
  Widget build(BuildContext context) {
    final today = DateTime.now();
    final done = habit.isDoneOn(today);
    final streak = habit.streak(today);
    return ListTile(
      leading: Icon(habit.icon),
      title: Text(habit.name),
      subtitle: Text(streak == 0 ? 'Start today' : '$streak day streak'),
      trailing: IconButton(
        onPressed: done ? null : onCheckIn,
        tooltip: 'Check in',
        icon: Icon(
          done ? Icons.check_circle : Icons.radio_button_unchecked,
          color: done ? Colors.green : null,
        ),
      ),
    );
  }
}
