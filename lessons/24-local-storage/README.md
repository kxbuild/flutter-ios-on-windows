# 24 Saving habits locally

中文：[README.zh.md](README.zh.md)

<!-- video -->
**Video**: [Bilibili](https://www.bilibili.com/video/BV1d4Uaz9Eag) · [YouTube](https://youtu.be/VXK5y5ahLTQ)
<!-- /video -->

**Code**: [start](start) | [final](final)

## Goals

- Understand how objects and JSON convert to each other
- Save data on the phone with shared_preferences
- Load data asynchronously at launch, and save automatically on every change

Until now, the habits you added were gone after closing the app. This lesson keeps them on the phone.

## 1 Objects and JSON

The phone stores text, not Dart objects. So we turn an object into JSON text first — that's serialization — and turn it back when reading. One habit as JSON looks like this:

```json
{"id": "1", "name": "Drink water", "iconKey": "water",
 "createdAt": "2026-11-19T08:00:00.000",
 "checkIns": ["2026-11-19T00:00:00.000"]}
```

Add two methods to `lib/models/habit.dart`. `toJson` turns the object into a Map, saving dates as text with `toIso8601String()`:

```dart
Map<String, dynamic> toJson() => {
  'id': id,
  'name': name,
  'iconKey': iconKey,
  'createdAt': createdAt.toIso8601String(),
  'checkIns': [for (final day in checkIns) day.toIso8601String()],
};
```

`Habit.fromJson` goes the other way, parsing the text back into dates with `DateTime.parse`:

```dart
factory Habit.fromJson(Map<String, dynamic> json) => Habit(
  id: json['id'] as String,
  name: json['name'] as String,
  iconKey: json['iconKey'] as String,
  createdAt: DateTime.parse(json['createdAt'] as String),
  checkIns: [
    for (final day in json['checkIns'] as List) DateTime.parse(day as String),
  ],
);
```

## 2 shared_preferences

shared_preferences is a plugin for saving simple key-value data on the phone — fine for small amounts of local storage. Install it:

```powershell
flutter pub add shared_preferences
```

Using it takes three steps: get the instance, write, read. Its methods are async, so `await` them:

```dart
final prefs = await SharedPreferences.getInstance();
await prefs.setString('habits', text);
prefs.getString('habits');
```

It contains native iOS code, so after installing, stop the app and Build & Run again (lesson 22).

## 3 Loading and saving

Open `lib/state/habit_store.dart`. Delete the three hard-coded sample habits so the list starts empty, and add a `loaded` flag:

```dart
static const _storageKey = 'habits';

final List<Habit> _habits = [];
bool _loaded = false;

/// False until the saved habits have been read.
bool get loaded => _loaded;
```

`load` reads the saved text, `jsonDecode`s it into a list, and calls `fromJson` on each item:

```dart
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
```

`_save` does the reverse. Then `_changed` refreshes the UI first and saves after:

```dart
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
```

Now replace `notifyListeners()` with `_changed()` in `add`, `update`, `remove` and `checkIn`.

Finally, load right after creating the HabitStore in `main.dart`:

```dart
create: (context) => HabitStore()..load(),
```

Loading takes a moment, so the home page shows a spinner until it's done:

```dart
body: !store.loaded
    ? const Center(child: CircularProgressIndicator())
    : habits.isEmpty
    ? const EmptyState()
```

## 4 Checking after a restart

With the samples gone, the first launch is empty. Add two habits, check one in, then stop debugging and click Build & Run again. A debug app can't be opened from the home screen, so running again stands in for a restart. The habits and check-ins are still there.

<!-- img: after-restart.png — habits and check-ins still there after running again -->

## Common mistake: dates can't go in directly

A `DateTime` can't be passed to `jsonEncode`; it throws. Save it as text with `toIso8601String()`, and read it back with `DateTime.parse`.

## Summary

- Object → `toJson` → `jsonEncode` to text for saving; reverse it when reading
- shared_preferences stores simple key-value data; its methods are async
- `load` at launch, `_save` after every change

## Key terms

| 中文 | English |
|---|---|
| JSON | JSON |
| 序列化 | serialization |
| 本地存储 | local storage |
| shared_preferences | shared_preferences |

## Ask AI

> Add toJson and fromJson to Habit, and use shared_preferences in HabitStore to save and load the habit list: load at launch, save after every change.

## Exercises

1. Add a button at the top right of the home page that deletes all habits (and clears the saved data).
