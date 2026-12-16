import 'package:flutter/foundation.dart';

import '../models/habit.dart';

class HabitStore extends ChangeNotifier {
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

  List<Habit> get habits => List.unmodifiable(_habits);

  int doneOn(DateTime day) =>
      _habits.where((habit) => habit.isDoneOn(day)).length;

  void add(Habit habit) {
    _habits.add(habit);
    notifyListeners();
  }

  void update(Habit habit, {required String name, required String iconKey}) {
    habit
      ..name = name
      ..iconKey = iconKey;
    notifyListeners();
  }

  void remove(Habit habit) {
    _habits.remove(habit);
    notifyListeners();
  }

  void checkIn(Habit habit) {
    habit.checkIn(DateTime.now());
    notifyListeners();
  }
}
