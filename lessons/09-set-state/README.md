# 09 StatefulWidget and setState

中文：[README.zh.md](README.zh.md)

<!-- video -->
**Video**: [Bilibili](https://www.bilibili.com/video/BV1RA1hz6EKz) · [YouTube](https://youtu.be/7ZAx-g6iVdk)
<!-- /video -->

**Code**: [start](start) | [final](final)

> The starting point is the default template of a new project, Counter. This lesson deletes it and writes a counter from scratch.

## Goals

- Know what state is: data that changes, where the screen must follow
- Tell StatelessWidget and StatefulWidget apart, and write a StatefulWidget with its State class
- Understand what setState does: change the data and make Flutter run build again

## 1 What state is

The number on a counter, whether a switch is on, the text in a field: that's **state**. It changes, and when it does, the screen has to follow.

- **StatelessWidget**: no state; once created, it never changes by itself;
- **StatefulWidget**: has its own state and redraws when it changes.

## 2 Writing a stateful widget

A StatefulWidget is two classes: the widget only creates the State, and the state and build live in the State class.

```dart
class CounterPage extends StatefulWidget {
  const CounterPage({super.key});

  @override
  State<CounterPage> createState() => _CounterPageState();
}

class _CounterPageState extends State<CounterPage> {
  int _count = 0;
```

The underscore in `_count` means it's private to this file. The screen shows a big number with minus, plus and reset buttons:

```dart
            Text('$_count', style: const TextStyle(fontSize: 72)),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  onPressed: () => _add(-1),
                  icon: const Icon(Icons.remove),
                ),
                IconButton(
                  onPressed: () => _add(1),
                  icon: const Icon(Icons.add),
                ),
              ],
            ),
            TextButton(onPressed: _reset, child: const Text('Reset')),
```

<!-- img: counter.png — the counter on the phone -->

## 3 What setState does

State changes go inside `setState`:

```dart
  void _add(int delta) {
    setState(() {
      _count += delta;
    });
  }

  void _reset() {
    setState(() {
      _count = 0;
    });
  }
```

`setState` does two things: it runs the code inside to change the data, then tells Flutter "the state changed". Flutter runs `build` again, which is called a **rebuild**. The new `build` reads the new `_count`, and the screen updates.

<!-- img: state-rebuild.png — setState → build → screen update -->

## 4 Common mistakes

- **Forgetting setState**: with just `_count += delta;` the data does change (printing shows it going up), but Flutter doesn't know, so the screen stays the same.
- **State inside build**: `int count = 0;` inside `build` resets to 0 on every rebuild, so the number never goes up. State belongs in a field of the State class.

## Summary

- State is data that changes, where the screen must follow
- A StatefulWidget is two classes; state lives in the State
- Change state inside setState so Flutter rebuilds

## Key terms

| English | 中文 |
|---|---|
| state | 状态 |
| StatefulWidget | 有状态 Widget |
| setState | setState |
| rebuild | 重建 |

## Ask AI

> Write a StatefulWidget counter: a big number with plus, minus and reset buttons, using setState to change the number.

## Exercises

1. Turn the number red when it's 10 or more.
