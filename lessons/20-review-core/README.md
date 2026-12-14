# 20 Review and challenge: Core

中文：[README.zh.md](README.zh.md)

<!-- video -->
**Video**: [Bilibili](https://www.bilibili.com/video/BV1g7CRzaEzv) · [YouTube](https://youtu.be/lAF7vhcz63Q)
<!-- /video -->

**Code**: [start](start) | [final](final)

## Goals

- Tie the core module together: buttons and gestures, lists, collections, forms, navigation, lifting state up, Provider
- Add swipe to delete and tap to edit to HabitDaily yourself
- Reuse a page: one form for both adding and editing

## 1 Core module recap

In lessons 11–19 we covered buttons and gestures, ListView, Dart collections, text fields and forms, and navigation. Then we started HabitDaily: the home list, adding habits, check-ins and lifting state up, and finally moved the habit list into a HabitStore with Provider, so any page can read it.

No new material in this lesson: we use what we know to finish a challenge.

<!-- img: core-recap.png — overview of the core module -->

## 2 Challenge: delete and edit

Try it yourself first, then compare with the reference solution below:

- Swipe a habit to the left to delete it
- Tap a habit to change its name and icon

Hints: use `Dismissible` for swiping; give `AddHabitPage` an optional `habit` parameter, and when it's passed, the page edits; add `remove` and `update` to `HabitStore`.

## 3 Swipe to delete

First add methods to `HabitStore` (`lib/state/habit_store.dart`). Both call `notifyListeners()` so the UI refreshes:

```dart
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
```

Then, in the home page's `itemBuilder` (`lib/pages/home_page.dart`), wrap each row in a `Dismissible`. `direction` allows right-to-left only, `background` is the red area revealed while swiping, and `onDismissed` calls `remove`:

```dart
itemBuilder: (context, index) {
  final habit = habits[index];
  return Dismissible(
    key: ValueKey(habit.id),
    direction: DismissDirection.endToStart,
    background: Container(
      color: Colors.red,
      alignment: Alignment.centerRight,
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: const Icon(Icons.delete, color: Colors.white),
    ),
    onDismissed: (_) =>
        context.read<HabitStore>().remove(habit),
    child: HabitTile(habit: habit),
  );
},
```

Save, swipe a row on the phone, and it's gone; the "done today" count updates too.

<!-- img: swipe-delete.png — swiping reveals the red delete background -->

## 4 Editing a habit

Editing uses the same form as adding, so there's no need for a second page. Give `AddHabitPage` an optional `habit` parameter:

```dart
const AddHabitPage({super.key, this.habit});

/// The habit to edit, or null to add a new one.
final Habit? habit;
```

When the page is first created, `initState` fills the form with the habit being edited:

```dart
@override
void initState() {
  super.initState();
  final habit = widget.habit;
  if (habit != null) {
    _nameController.text = habit.name;
    _iconKey = habit.iconKey;
  }
}
```

On save, check `widget.habit`: null means create, otherwise call `update`. The title follows suit:

```dart
appBar: AppBar(
  title: Text(widget.habit == null ? 'New habit' : 'Edit habit'),
),
```

Finally, give `HabitTile` a tap handler that opens the edit page:

```dart
onTap: () => Navigator.push(
  context,
  MaterialPageRoute(builder: (context) => AddHabitPage(habit: habit)),
),
```

<!-- img: edit-habit.png — the page title says Edit habit, the form holds the old name -->

## 5 Common mistake: Dismissible keys must be unique

The `key` identifies which row was swiped away. With `ValueKey(habit.name)`, two habits with the same name get mixed up, or even throw an error. Use the unique `id` instead — that's why lesson 17 generates an id for every new habit.

## Summary

- Swipe to delete with `Dismissible`, keyed by the unique id
- One form page handles both adding and editing through the optional `habit` parameter; `initState` fills in the old values
- Data changes live in `HabitStore` and end with `notifyListeners()`

## Key terms

| 中文 | English |
|---|---|
| 滑动删除 | swipe to delete |
| 唯一键 | key |
| 可选参数 | optional parameter |
| 初始化 | initState |

## Ask AI

> Add Dismissible swipe-to-delete to the habits on the home page, keyed by habit.id. Tapping a row opens AddHabitPage to edit it: give AddHabitPage an optional habit parameter, and add remove and update to HabitStore.

## Exercises

1. After deleting, show a SnackBar with an Undo action.
