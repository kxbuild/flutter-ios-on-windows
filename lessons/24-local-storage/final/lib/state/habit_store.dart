import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/habit.dart';

class HabitStore extends ChangeNotifier {
  static const _storageKey = 'habits';

  final List<Habit> _habits = [];
  bool _loaded = false;

  /// False until the saved habits have been read.
  bool get loaded => _loaded;

  List<Habit> get habits => List.unmodifiable(_habits);

  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getString(_storageKey);
    if (saved != null) {
      final list = jsonDecode(saved) as List;
      _habits.addAll([
        for (final item in list) Habit.fromJson(item as Map<String, dynamic>),
      ]);
    }
    _loaded = true;
    notifyListeners();
  }

  Future<void> _save() async {
    final prefs = await SharedPreferences.getInstance();
    final list = [for (final habit in _habits) habit.toJson()];
    await prefs.setString(_storageKey, jsonEncode(list));
  }

  /// Every change is shown right away and then saved.
  void _changed() {
    notifyListeners();
    _save();
  }

  int doneOn(DateTime day) =>
      _habits.where((habit) => habit.isDoneOn(day)).length;

  void add(Habit habit) {
    _habits.add(habit);
    _changed();
  }

  void update(Habit habit, {required String name, required String iconKey}) {
    habit
      ..name = name
      ..iconKey = iconKey;
    _changed();
  }

  void remove(Habit habit) {
    _habits.remove(habit);
    _changed();
  }

  void checkIn(Habit habit) {
    habit.checkIn(DateTime.now());
    _changed();
  }
}
