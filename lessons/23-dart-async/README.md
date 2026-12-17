# 23 Dart basics: async programming

中文：[README.zh.md](README.zh.md)

<!-- video -->
**Video**: [Bilibili](https://www.bilibili.com/video/BV1sEmXzoEzN) · [YouTube](https://youtu.be/2ay7eVG6QII)
<!-- /video -->

**Code**: [start](start) | [final](final)

## Goals

- See why we need async code: slow work must not freeze the UI
- Read `Future`, `async` and `await`: a value that arrives later, and how to wait for it
- Handle async errors with `try` / `catch` / `finally`

This is a Dart crash-course lesson: the app code doesn't change. The practice file is `bin/async_basics.dart`; run it in the terminal:

```powershell
dart run bin/async_basics.dart
```

## 1 Why async

Reading files and going online take time. If the app just sat waiting, the UI would freeze: buttons stop responding, animations stop.

Asynchronous means: go do something else, and come back when the result arrives. Local storage and networking in the next lessons are async, so let's get the idea straight here.

<!-- img: async-timeline.png — timeline: blocking wait vs. doing other work meanwhile -->

## 2 Future

A `Future` is like an order ticket: you get the ticket now, the food comes a little later. `Future<String>` means "you'll get a String later".

`Future.delayed` delivers its result after a while, which is handy for faking a download:

```dart
/// Pretends to download a quote: the result arrives two seconds later.
Future<String> downloadQuote() {
  return Future.delayed(
    const Duration(seconds: 2),
    () => 'Small steps every day.',
  );
}
```

## 3 async and await

Print `downloadQuote()` directly and you only get the ticket: the output is `Instance of 'Future<String>'`, not the text:

```dart
// 1. Without await: we only get the Future, not the text.
print('1. ${downloadQuote()}');
```

To get the result, `await` it. A function that uses `await` must be marked `async`, and that includes `main`:

```dart
Future<void> main() async {
  // ...
  print('2. Downloading...');
  final quote = await downloadQuote();
  print('2. Got: $quote');
```

`await` makes `main` wait here for two seconds, but the rest of the program isn't blocked.

**Common mistake**: forget `await` and you get `Instance of 'Future'`. When you see that output, check for a missing `await` first.

## 4 Handling errors

Async work can fail too, for example without a network. An exception thrown in an `async` function is caught with `try` / `catch`; code in `finally` runs either way:

```dart
/// Pretends to fail, like a request without a network.
Future<String> downloadWithoutNetwork() async {
  await Future.delayed(const Duration(seconds: 1));
  throw Exception('No network');
}
```

```dart
  // 3. Errors: catch them like any other exception.
  try {
    await downloadWithoutNetwork();
  } catch (error) {
    print('3. Failed: $error');
  } finally {
    print('3. Done, with or without a quote');
  }
```

The output:

```text
1. Instance of 'Future<String>'
2. Downloading...
2. Got: Small steps every day.
3. Failed: Exception: No network
3. Done, with or without a quote
```

## Summary

- Do slow work asynchronously so the UI stays responsive
- A `Future` is a value that comes later; `await` waits for it, inside an `async` function
- Catch async errors with `try` / `catch`

## Key terms

| 中文 | English |
|---|---|
| 异步 | asynchronous |
| Future | Future |
| async / await | async / await |
| 异常 | exception |

## Ask AI

> Write a download function that returns Future<String>, wait for the result with await, and handle the no-network error with try / catch.

## Exercises

1. Use `Future.wait` to wait for two `downloadQuote` calls at once, and see how many seconds it takes in total.
