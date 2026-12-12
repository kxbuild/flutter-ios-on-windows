import 'package:flutter/material.dart';

import '../models/habit.dart';
import '../widgets/empty_state.dart';
import '../widgets/habit_tile.dart';
import '../widgets/today_header.dart';
import 'add_habit_page.dart';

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

  void _checkIn(Habit habit) {
    setState(() => habit.checkIn(DateTime.now()));
  }

  @override
  Widget build(BuildContext context) {
    final today = DateTime.now();
    final done = _habits.where((habit) => habit.isDoneOn(today)).length;
    return Scaffold(
      appBar: AppBar(title: const Text('HabitDaily')),
      body: _habits.isEmpty
          ? const EmptyState()
          : Column(
              children: [
                TodayHeader(done: done, total: _habits.length),
                Expanded(
                  child: ListView.builder(
                    itemCount: _habits.length,
                    itemBuilder: (context, index) {
                      final habit = _habits[index];
                      return HabitTile(
                        habit: habit,
                        onCheckIn: () => _checkIn(habit),
                      );
                    },
                  ),
                ),
              ],
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: _addHabit,
        tooltip: 'Add habit',
        child: const Icon(Icons.add),
      ),
    );
  }
}
