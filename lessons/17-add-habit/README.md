# 17 Adding a habit

中文：[README.zh.md](README.zh.md)

<!-- video -->
**Video**: [Bilibili](https://www.bilibili.com/video/BV1wPC4zqELc) · [YouTube](https://youtu.be/KwnfcGzVN-c)
<!-- /video -->

**Code**: [start](start) | [final](final)

## Goals

- Build HabitDaily's add page: enter a name, pick an icon
- Make a single-choice icon picker with Wrap and ChoiceChip
- On save, create a Habit and bring it back to the home list

## 1 The add page

Create `lib/pages/add_habit_page.dart`. The form is the same as in lesson 14: a name field that can't be empty. `autofocus: true` puts the focus in the field as soon as the page opens, so the keyboard comes up right away:

```dart
            TextFormField(
              controller: _nameController,
              autofocus: true,
              decoration: const InputDecoration(
                labelText: 'Name',
                hintText: 'e.g. Drink water',
              ),
```

The home page gets a plus button that opens it:

```dart
      floatingActionButton: FloatingActionButton(
        onPressed: _addHabit,
        tooltip: 'Add habit',
        child: const Icon(Icons.add),
      ),
```

## 2 Picking an icon

The icons are a set of single-choice chips: **Wrap** moves them to a new line when they don't fit, **ChoiceChip** is a selectable chip, and collection for makes one per entry in the icon table:

```dart
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final entry in habitIcons.entries)
                  ChoiceChip(
                    label: Icon(entry.value),
                    showCheckmark: false,
                    selected: entry.key == _iconKey,
                    onSelected: (_) => setState(() => _iconKey = entry.key),
                  ),
              ],
            ),
```

The selected icon is kept in `_iconKey`; tapping one switches it with `setState`.

<!-- img: add-habit.png — the add page with the name field and icon chips -->

## 3 Back to the home page

On save, create a `Habit`. Each habit needs a unique **id**; for now it's the current time in microseconds:

```dart
  void _save() {
    if (!_formKey.currentState!.validate()) return;
    final habit = Habit(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      name: _nameController.text.trim(),
      iconKey: _iconKey,
      createdAt: DateTime.now(),
    );
    Navigator.pop(context, habit);
  }
```

The home page awaits it and adds it to the list:

```dart
  Future<void> _addHabit() async {
    final habit = await Navigator.push<Habit>(
      context,
      MaterialPageRoute(builder: (context) => const AddHabitPage()),
    );
    if (habit == null) return;
    setState(() => _habits.add(habit));
  }
```

## 4 Common mistake

Like last lesson, the user may just go back. Then `habit` is `null`, and `if (habit == null) return;` makes us do nothing: open the add page, go back, and the list is unchanged, with no error.

## Summary

- The add page reuses forms and navigation
- Wrap plus ChoiceChip makes a single choice; collection for builds the options
- On save, create a Habit, pop it back, and await it on the home page

## Key terms

| English | 中文 |
|---|---|
| ChoiceChip | 单选标签 |
| Wrap | 自动换行 |
| id | 唯一标识 |
| focus | 焦点 |

## Ask AI

> Build an add-habit page: the name can't be empty, pick an icon from habitIcons with Wrap and ChoiceChip, and on save create a Habit and return it to the home page with Navigator.pop.

## Exercises

1. Limit habit names to 20 characters (hint: `maxLength`).
