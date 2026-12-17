# 23 Dart：异步编程

English: [README.md](README.md)

<!-- video -->
**视频**：[Bilibili](https://www.bilibili.com/video/BV1sEmXzoEzN) · [YouTube](https://youtu.be/2ay7eVG6QII)
<!-- /video -->

**代码**：起点 [start](start) ｜ 完成 [final](final)

## 本课目标

- 明白为什么要异步：耗时的事不能卡住界面
- 读懂 `Future`、`async`、`await`：一个“将来才有结果的值”和怎么等它
- 会用 `try` / `catch` / `finally` 处理异步出错

这一课是 Dart 速成课，App 代码不变，练习文件是 `bin/async_basics.dart`，在终端运行：

```powershell
dart run bin/async_basics.dart
```

## 1 为什么要异步

读文件、上网都要等。如果一直干等，界面就卡住了，按钮点不动，动画也停了。

异步（asynchronous）的意思是：先去忙别的，结果到了再回来处理。接下来几课的本地保存和网络请求都是异步的，所以先在这里把概念弄清楚。

<!-- img: async-timeline.png — 同步干等 vs 异步先忙别的的时间线 -->

## 2 Future

`Future` 像一张取餐小票：现在拿到的是小票，餐要等一会儿才来。`Future<String>` 的意思是“将来会给你一个 String”。

`Future.delayed` 过一段时间再给结果，正好用来模拟下载：

```dart
/// Pretends to download a quote: the result arrives two seconds later.
Future<String> downloadQuote() {
  return Future.delayed(
    const Duration(seconds: 2),
    () => 'Small steps every day.',
  );
}
```

## 3 async 和 await

直接打印 `downloadQuote()`，拿到的只是那张“小票”，输出是 `Instance of 'Future<String>'`，不是文字：

```dart
// 1. Without await: we only get the Future, not the text.
print('1. ${downloadQuote()}');
```

要拿到结果，就用 `await` 等它。用了 `await` 的函数要标上 `async`，`main` 也一样：

```dart
Future<void> main() async {
  // ...
  print('2. Downloading...');
  final quote = await downloadQuote();
  print('2. Got: $quote');
```

`await` 让 `main` 在这里等两秒，但程序的其他部分不会被卡住。

**易错点**：忘了写 `await`，拿到的就是 `Instance of 'Future'`。看到这行输出，先检查有没有漏 `await`。

## 4 处理错误

异步的事也会失败，比如没网。`async` 函数里抛出的异常（exception），用 `try` / `catch` 接住就行，`finally` 里的代码不管成功失败都会执行：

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

运行后的输出：

```text
1. Instance of 'Future<String>'
2. Downloading...
2. Got: Small steps every day.
3. Failed: Exception: No network
3. Done, with or without a quote
```

## 小结

- 耗时的事用异步，界面才不卡
- `Future` 是将来的值，`await` 等它，函数要标 `async`
- 用 `try` / `catch` 接住异步错误

## 本课术语

| 中文 | English |
|---|---|
| 异步 | asynchronous |
| Future | Future |
| async / await | async / await |
| 异常 | exception |

## 让 AI 来做

> 写一个返回 Future<String> 的下载函数，用 await 等结果，用 try / catch 处理没网的错误。

## 课后练习

1. 用 `Future.wait` 同时等两个 `downloadQuote`，看总共花了几秒。
