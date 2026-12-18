import 'package:flutter/material.dart';

/// The icons a habit can use, by the key stored with the habit.
const habitIcons = <String, IconData>{
  'water': Icons.water_drop,
  'book': Icons.menu_book,
  'run': Icons.directions_run,
  'sleep': Icons.bedtime,
  'code': Icons.code,
  'music': Icons.music_note,
  'food': Icons.restaurant,
  'mind': Icons.self_improvement,
};

class Habit {
  Habit({
    required this.id,
    required this.name,
    required this.iconKey,
    required this.createdAt,
    List<DateTime>? checkIns,
  }) : checkIns = checkIns ?? [];

  factory Habit.fromJson(Map<String, dynamic> json) => Habit(
    id: json['id'] as String,
    name: json['name'] as String,
    iconKey: json['iconKey'] as String,
    createdAt: DateTime.parse(json['createdAt'] as String),
    checkIns: [
      for (final day in json['checkIns'] as List) DateTime.parse(day as String),
    ],
  );

  final String id;
  String name;
  String iconKey;
  final DateTime createdAt;
  final List<DateTime> checkIns;

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'iconKey': iconKey,
    'createdAt': createdAt.toIso8601String(),
    'checkIns': [for (final day in checkIns) day.toIso8601String()],
  };

  IconData get icon => habitIcons[iconKey] ?? Icons.check_circle;

  bool isDoneOn(DateTime day) =>
      checkIns.any((checkIn) => DateUtils.isSameDay(checkIn, day));

  void checkIn(DateTime day) {
    if (!isDoneOn(day)) checkIns.add(DateUtils.dateOnly(day));
  }

  /// Days in a row up to [today]. Today counts once it is checked in.
  int streak(DateTime today) {
    var day = DateUtils.dateOnly(today);
    if (!isDoneOn(day)) day = DateUtils.addDaysToDate(day, -1);
    var count = 0;
    while (isDoneOn(day)) {
      count++;
      day = DateUtils.addDaysToDate(day, -1);
    }
    return count;
  }
}
