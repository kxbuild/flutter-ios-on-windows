import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../state/habit_store.dart';
import '../widgets/empty_state.dart';
import '../widgets/habit_tile.dart';
import '../widgets/today_header.dart';
import 'add_habit_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final store = context.watch<HabitStore>();
    final habits = store.habits;
    return Scaffold(
      appBar: AppBar(title: const Text('HabitDaily')),
      body: habits.isEmpty
          ? const EmptyState()
          : Column(
              children: [
                TodayHeader(
                  done: store.doneOn(DateTime.now()),
                  total: habits.length,
                ),
                Expanded(
                  child: ListView.builder(
                    itemCount: habits.length,
                    itemBuilder: (context, index) =>
                        HabitTile(habit: habits[index]),
                  ),
                ),
              ],
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const AddHabitPage()),
        ),
        tooltip: 'Add habit',
        child: const Icon(Icons.add),
      ),
    );
  }
}
