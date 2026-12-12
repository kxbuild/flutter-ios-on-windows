import 'package:flutter/material.dart';

import '../models/habit.dart';
import 'add_habit_page.dart';
import '../widgets/empty_state.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final List<Habit> _habits = [
    Habit(
      id: '1',
      name: 'Drink water',
      iconKey: 'water',
      createdAt: DateTime.now(),
    ),
    Habit(
      id: '2',
      name: 'Read 20 pages',
      iconKey: 'book',
      createdAt: DateTime.now(),
    ),
    Habit(
      id: '3',
      name: 'Go for a run',
      iconKey: 'run',
      createdAt: DateTime.now(),
    ),
  ];

  Future<void> _addHabit() async {
    final habit = await Navigator.push<Habit>(
      context,
      MaterialPageRoute(builder: (context) => const AddHabitPage()),
    );
    if (habit == null) return;
    setState(() => _habits.add(habit));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('HabitDaily')),
      body: _habits.isEmpty
          ? const EmptyState()
          : ListView.builder(
              itemCount: _habits.length,
              itemBuilder: (context, index) {
                final habit = _habits[index];
                return ListTile(
                  leading: Icon(habit.icon),
                  title: Text(habit.name),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: _addHabit,
        tooltip: 'Add habit',
        child: const Icon(Icons.add),
      ),
    );
  }
}
