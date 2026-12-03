# 11 Buttons and gestures

中文：[README.zh.md](README.zh.md)

<!-- video -->
**Video**: [Bilibili](https://www.bilibili.com/video/BV1rjkBzPESC) · [YouTube](https://youtu.be/fnqhD1p86dc)
<!-- /video -->

**Code**: [start](start) | [final](final)

> The starting point is the default template of a new project, Gestures.

## Goals

- Know the four common buttons: ElevatedButton, FilledButton, TextButton, IconButton
- Know that passing `null` to `onPressed` disables a button
- Make any widget respond to tap, double tap, and long press with GestureDetector
- Add ripple feedback with InkWell

## 1 The button family

The four buttons look different but work the same: `onPressed` is the function to run when tapped, a **callback**. Here each button changes the background color:

```dart
                ElevatedButton(
                  onPressed: () => _setBackground(Colors.amber.shade100),
                  child: const Text('Amber'),
                ),
                FilledButton(
                  onPressed: () => _setBackground(Colors.teal.shade100),
                  child: const Text('Teal'),
                ),
                TextButton(
                  onPressed: () => _setBackground(Colors.white),
                  child: const Text('White'),
                ),
                IconButton(
                  onPressed: () => _setBackground(Colors.pink.shade100),
                  icon: const Icon(Icons.palette),
                ),
```

The background color is state, so the page is a StatefulWidget and `_setBackground` uses `setState`. The buttons sit in a `Wrap`, which moves to a new line when they don't fit.

## 2 Disabled

Pass `null` to `onPressed`, and the button turns grey and can't be tapped:

```dart
                const ElevatedButton(onPressed: null, child: Text('Disabled')),
```

## 3 Gestures

Widgets that aren't buttons can respond too: wrap them in a **GestureDetector** and fill in `onTap`, `onDoubleTap`, `onLongPress` as needed:

```dart
            GestureDetector(
              onTap: () => _say('Tap'),
              onDoubleTap: () => _say('Double tap'),
              onLongPress: () => _say('Long press'),
              child: Container(
```

`_say` shows a SnackBar at the bottom of the screen:

```dart
  void _say(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), duration: const Duration(seconds: 1)),
    );
  }
```

<!-- img: snackbar.png — the SnackBar after a long press -->

## 4 Ripples

GestureDetector gives no visual feedback. For a Material ripple, use **InkWell**, inside a `Material` that draws it:

```dart
            Material(
              color: Colors.indigo.shade50,
              child: InkWell(
                onTap: () => _say('Ripple!'),
```

## 5 Common mistake

`onPressed: _say('Tap')` and `onPressed: () => _say('Tap')` differ by a few characters but mean very different things: the first **calls the function while building the screen** and passes its result to the button; the second calls it on tap. A callback must be the function itself.

## Summary

- Four buttons; `onPressed` is what happens on tap
- `onPressed: null` disables a button
- GestureDetector makes any widget respond to gestures; InkWell adds a ripple

## Key terms

| English | 中文 |
|---|---|
| button | 按钮 |
| gesture | 手势 |
| callback | 回调 |
| ripple | 水波纹 |
| SnackBar | SnackBar |

## Ask AI

> Add a GestureDetector to this page that shows a SnackBar saying Long press on long press.

## Exercises

1. On long press, show a confirmation dialog (`showDialog`) instead.
