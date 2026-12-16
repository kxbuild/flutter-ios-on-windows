import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/habit.dart';
import '../pages/add_habit_page.dart';
import '../state/habit_store.dart';

class HabitTile extends StatelessWidget {
  const HabitTile({super.key, required this.habit});

  final Habit habit;

  @override
  Widget build(BuildContext context) {
    final today = DateTime.now();
    final done = habit.isDoneOn(today);
    final streak = habit.streak(today);
    return ListTile(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => AddHabitPage(habit: habit)),
      ),
      leading: Icon(habit.icon),
      title: Text(habit.name),
      subtitle: Text(streak == 0 ? 'Start today' : '$streak day streak'),
      trailing: IconButton(
        onPressed: done
            ? null
            : () => context.read<HabitStore>().checkIn(habit),
        tooltip: 'Check in',
        icon: Icon(
          done ? Icons.check_circle : Icons.radio_button_unchecked,
          color: done ? Theme.of(context).colorScheme.primary : null,
        ),
      ),
    );
  }
}
