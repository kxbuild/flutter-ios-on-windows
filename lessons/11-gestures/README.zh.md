# 11 按钮与手势

English: [README.md](README.md)

<!-- video -->
**视频**：[Bilibili](https://www.bilibili.com/video/BV1rjkBzPESC) · [YouTube](https://youtu.be/fnqhD1p86dc)
<!-- /video -->

**代码**：起点 [start](start) ｜ 完成 [final](final)

> 起点是新工程 Gestures 的默认模板。

## 本课目标

- 认识四种常用按钮（button）：ElevatedButton、FilledButton、TextButton、IconButton
- 知道 `onPressed` 传 `null` 就是禁用
- 用 GestureDetector 让任意 Widget 响应单击、双击、长按
- 用 InkWell 给点按加上水波纹（ripple）反馈

## 1 按钮家族

四种按钮长得不一样，用法一样：`onPressed` 是点击时要执行的函数，叫**回调**（callback）。这里每个按钮把背景换成一种颜色：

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

背景色是状态，所以页面是 StatefulWidget，`_setBackground` 里用 `setState`。按钮放在 `Wrap` 里，一行放不下会自动换行。

## 2 禁用状态

`onPressed` 传 `null`，按钮就变灰、点不动：

```dart
                const ElevatedButton(onPressed: null, child: Text('Disabled')),
```

## 3 手势

不是按钮的 Widget 也能响应点按：包一层 **GestureDetector**，按需要填 `onTap`、`onDoubleTap`、`onLongPress`：

```dart
            GestureDetector(
              onTap: () => _say('Tap'),
              onDoubleTap: () => _say('Double tap'),
              onLongPress: () => _say('Long press'),
              child: Container(
```

`_say` 在屏幕底部弹出一条 SnackBar 提示：

```dart
  void _say(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), duration: const Duration(seconds: 1)),
    );
  }
```

<!-- img: snackbar.png — 长按后底部弹出的 SnackBar -->

## 4 水波纹

GestureDetector 没有点按的视觉反馈。想要 Material 风格的水波纹，用 **InkWell**，外面要有一个 `Material` 来画波纹：

```dart
            Material(
              color: Colors.indigo.shade50,
              child: InkWell(
                onTap: () => _say('Ripple!'),
```

## 5 易错点

`onPressed: _say('Tap')` 和 `onPressed: () => _say('Tap')` 只差几个字符，意思完全不同：前者在**画界面的时候就调用了**函数，把结果传给按钮；后者才是“点击时再调用”。回调要传函数本身。

## 小结

- 四种按钮，`onPressed` 是点击时要做的事
- `onPressed` 为 `null` 就是禁用
- GestureDetector 让任意 Widget 响应手势，InkWell 加水波纹

## 本课术语

| 中文 | English |
|---|---|
| 按钮 | button |
| 手势 | gesture |
| 回调 | callback |
| 水波纹 | ripple |
| SnackBar | SnackBar |

## 让 AI 来做

> 在这个页面加一个 GestureDetector，长按时弹出 SnackBar 提示 Long press。

## 课后练习

1. 长按那块区域时，改成弹出一个确认对话框（`showDialog`）。
