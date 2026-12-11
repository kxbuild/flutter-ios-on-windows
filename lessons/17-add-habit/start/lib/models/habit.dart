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

  final String id;
  String name;
  String iconKey;
  final DateTime createdAt;
  final List<DateTime> checkIns;

  IconData get icon => habitIcons[iconKey] ?? Icons.check_circle;
}
