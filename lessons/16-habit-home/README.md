# 16 HabitDaily: the home screen

中文：[README.zh.md](README.zh.md)

<!-- video -->
**Video**: [Bilibili](https://www.bilibili.com/video/BV1WyC7zEEQ2) · [YouTube](https://youtu.be/RE_Ke6wQI4A)
<!-- /video -->

**Code**: [start](start) | [final](final)

> The starting point is the default template of a new project, HabitDaily. From here to lesson 38, everything builds on this app.

## Goals

- Know what HabitDaily will look like, and the steps to build it
- Plan the project in models / pages / widgets folders, and learn to split files and import them
- Write the Habit model class and show the home list from sample data
- Show an empty state when the list is empty

## 1 The app we're building

HabitDaily is a habit tracker: add habits, check in every day, see your streak and a calendar, keep data on the phone, get daily reminders, and ship it to the App Store. The coming lessons add these features one at a time.

<!-- img: habitdaily-roadmap.png — the HabitDaily roadmap -->

## 2 Project structure

As the code grows, putting it all in `main.dart` gets hard to find your way around. Start with three folders:

| Folder | What |
|---|---|
| `lib/models/` | data: what a habit is |
| `lib/pages/` | whole pages |
| `lib/widgets/` | small reusable widgets |

`main.dart` only starts the app:

```dart
import 'package:flutter/material.dart';

import 'pages/home_page.dart';

void main() {
  runApp(const HabitDailyApp());
}
```

## 3 The habit model

A **model** is a class that describes a thing. A habit has an id, a name, an icon, a creation time, and the dates of each check-in:

```dart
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
```

Fields that never change are `final`; the name and icon can be edited later, so they aren't. The icon is stored as a short key (`iconKey`) and looked up in an icon table, which also makes saving to the phone easy later.

## 4 The home list

The home page starts with three pieces of **sample data**, shown with `ListView.builder`:

```dart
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
```

With no habits, don't leave a blank screen: show an **empty state** that tells the user what to do next (`widgets/empty_state.dart`):

```dart
            Text(
              'No habits yet',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            const Text(
              'Tap + to add your first habit.',
```

<!-- img: home.png — the home page with three habits -->

## 5 Common mistakes

- Keep one main class per file;
- import your own files with relative paths, like `import '../models/habit.dart';`;
- when a class can't be found, check for a missing import first.

## Summary

- Split code into models / pages / widgets, one main class per file
- A model class describes what information a thing has
- Show an empty state when the list is empty

## Key terms

| English | 中文 |
|---|---|
| model | 模型 |
| sample data | 假数据 |
| empty state | 空状态 |
| import | 导入 |

## Ask AI

> Write a Habit model class with id, name, iconKey, createdAt and a list of check-in dates, then a home page that shows the habits with ListView.builder and an empty state when the list is empty.

## Exercises

1. Add an "Add habit" button to the empty state (no navigation yet).
