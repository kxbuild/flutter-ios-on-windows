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
      body: !store.loaded
          ? const Center(child: CircularProgressIndicator())
          : habits.isEmpty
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
                    itemBuilder: (context, index) {
                      final habit = habits[index];
                      return Dismissible(
                        key: ValueKey(habit.id),
                        direction: DismissDirection.endToStart,
                        background: Container(
                          color: Theme.of(context).colorScheme.error,
                          alignment: Alignment.centerRight,
                          padding: const EdgeInsets.symmetric(horizontal: 24),
                          child: Icon(
                            Icons.delete,
                            color: Theme.of(context).colorScheme.onError,
                          ),
                        ),
                        onDismissed: (_) =>
                            context.read<HabitStore>().remove(habit),
                        child: HabitTile(habit: habit),
                      );
                    },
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
