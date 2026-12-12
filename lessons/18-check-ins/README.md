# 18 Check-ins and lifting state up

中文：[README.zh.md](README.zh.md)

<!-- video -->
**Video**: [Bilibili](https://www.bilibili.com/video/BV1p4ywzBEqb) · [YouTube](https://youtu.be/OpwaZYJ763U)
<!-- /video -->

**Code**: [start](start) | [final](final)

## Goals

- Write the check-in and streak logic in the model, comparing dates by day only
- Pull each row out into HabitTile and tell the parent about check-ins with a callback
- Understand lifting state up: state that several widgets need lives in their common parent

## 1 The check-in button

The check-in logic lives in the `Habit` model: whether it's done today, and checking in once.

```dart
  bool isDoneOn(DateTime day) =>
      checkIns.any((checkIn) => DateUtils.isSameDay(checkIn, day));

  void checkIn(DateTime day) {
    if (!isDoneOn(day)) checkIns.add(DateUtils.dateOnly(day));
  }
```

Each list row becomes a `HabitTile` (`widgets/habit_tile.dart`) with a check-in button on the right: an empty circle before, a green check after, and then the button is disabled.

```dart
      trailing: IconButton(
        onPressed: done ? null : onCheckIn,
        tooltip: 'Check in',
        icon: Icon(
          done ? Icons.check_circle : Icons.radio_button_unchecked,
          color: done ? Colors.green : null,
        ),
      ),
```

## 2 The streak

The streak is counted like this: go back from today one day at a time; if today isn't checked in yet, start from yesterday; stop at the first day without a check-in.

```dart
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
```

`HabitTile` shows it as the subtitle:

```dart
      subtitle: Text(streak == 0 ? 'Start today' : '$streak day streak'),
```

<!-- img: check-in.png — the green check and the streak after checking in -->

## 3 Lifting state up

The header shows how many habits are done today, so it needs every habit's check-ins; each row needs them too. State that several widgets need goes into their **common parent**, here `HomePage`. That's **lifting state up**.

<!-- img: lift-state.png — state in HomePage, passed down to TodayHeader and HabitTile -->

`HabitTile` doesn't change data; it only displays it, and tells its parent through the `onCheckIn` callback:

```dart
class HabitTile extends StatelessWidget {
  const HabitTile({super.key, required this.habit, required this.onCheckIn});

  final Habit habit;
  final VoidCallback onCheckIn;
```

`HomePage` does the change with `setState`, and the header and list refresh together:

```dart
  void _checkIn(Habit habit) {
    setState(() => habit.checkIn(DateTime.now()));
  }
```

```dart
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
```

## 4 Common mistake

A `DateTime` carries hours, minutes, and seconds. Morning and evening of the same day aren't equal with `==`. To ask "same day?", use `DateUtils.isSameDay`; when storing a check-in, `DateUtils.dateOnly` drops the time.

<!-- img: same-day.png — two times on the same day aren't equal with == -->

## Summary

- Check-in and streak logic lives in the model; compare dates with isSameDay
- Child widgets only display, and use callbacks to tell the parent
- State that several widgets need goes up to their common parent

## Key terms

| English | 中文 |
|---|---|
| check-in | 打卡 |
| streak | 连续天数 |
| lifting state up | 状态提升 |
| callback | 回调 |

## Ask AI

> Add check-in and streak methods to Habit, comparing dates with DateUtils.isSameDay; have HabitTile tell the home page about check-ins with a callback, lift the state up to HomePage, and show how many are done today at the top.

## Exercises

1. Let a checked-in habit be tapped again to undo today's check-in.
