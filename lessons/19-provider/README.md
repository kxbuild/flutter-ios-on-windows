# 19 State management with Provider

中文：[README.zh.md](README.zh.md)

<!-- video -->
**Video**: [Bilibili](https://www.bilibili.com/video/BV1UNC2zqEEL) · [YouTube](https://youtu.be/fLA3E6iPY2A)
<!-- /video -->

**Code**: [start](start) | [final](final)

## Goals

- See why state management helps: passing callbacks and results down and up gets messy
- Write a HabitStore with ChangeNotifier that calls notifyListeners when data changes
- Put it at the top of the widget tree with ChangeNotifierProvider
- Tell `context.watch` and `context.read` apart

## 1 Why state management

Right now the data lives in the home page: callbacks go down, results come back up. With more pages, passing everything layer by layer gets messy.

A different approach: put the data in a **store** at the top of the widget tree. Whoever needs it takes it, and when the data changes, everything using it refreshes.

<!-- img: provider.png — passing callbacks down vs. reading from a store -->

## 2 Writing HabitStore

First add the `provider` package (lesson 22 covers packages):

```powershell
flutter pub add provider
```

A **ChangeNotifier** is a class that can notify: after changing data, it calls **notifyListeners**, and widgets listening to it rebuild. Move the habit list and the check-in and add logic into `lib/state/habit_store.dart`:

```dart
class HabitStore extends ChangeNotifier {
```

```dart
  List<Habit> get habits => List.unmodifiable(_habits);

  int doneOn(DateTime day) =>
      _habits.where((habit) => habit.isDoneOn(day)).length;

  void add(Habit habit) {
    _habits.add(habit);
    notifyListeners();
  }

  void checkIn(Habit habit) {
    habit.checkIn(DateTime.now());
    notifyListeners();
  }
}
```

`habits` returns an unmodifiable list, so outside code can only change data through `add` and `checkIn`, and every change is sure to notify.

## 3 Providing and reading

`ChangeNotifierProvider` puts the store at the top of the tree:

```dart
void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => HabitStore(),
      child: const HabitDailyApp(),
    ),
  );
}
```

Any widget below can get it, in two ways:

- **watch**: get the data, and rebuild when it changes. Use it in `build`:

```dart
    final store = context.watch<HabitStore>();
    final habits = store.habits;
```

- **read**: get it once, without rebuilding. Use it in tap handlers:

```dart
        onPressed: done
            ? null
            : () => context.read<HabitStore>().checkIn(habit),
```

## 4 Removing the callbacks

With the store, callbacks no longer need passing around:

- `HomePage` becomes a StatelessWidget and no longer keeps the list;
- `HabitTile` no longer needs `onCheckIn`, just a `habit`:

```dart
  const HabitTile({super.key, required this.habit});
```

- the add page adds straight to the store and closes, with no result to bring back:

```dart
    context.read<HabitStore>().add(habit);
    Navigator.pop(context);
```

Try it on the phone: checking in and adding work as before, with much cleaner code.

<!-- img: provider-app.png — the home page with Provider, same features -->

## 5 Common mistakes

- Forgetting `notifyListeners` after a change: the data did change, but nobody knows, so the screen stays the same.
- Using `watch` in a tap handler: remember, watch in `build`, read in tap handlers.

## Summary

- Put data in a store written as a ChangeNotifier, and call notifyListeners after changes
- ChangeNotifierProvider puts the store at the top
- watch in build, read in tap handlers

## Key terms

| English | 中文 |
|---|---|
| state management | 状态管理 |
| Provider | Provider |
| ChangeNotifier | ChangeNotifier |
| notifyListeners | 通知 |
| store | 存储 |

## Ask AI

> Use the provider package to move the habit list into a ChangeNotifier called HabitStore; read it with context.watch on the home page, call check-in and add through context.read, and remove the old callbacks.

## Exercises

1. Show the total number of habits in the AppBar, also read from the store.
