# 09 setState 与状态

English: [README.md](README.md)

<!-- video -->
**视频**：[Bilibili](https://www.bilibili.com/video/BV1RA1hz6EKz) · [YouTube](https://youtu.be/7ZAx-g6iVdk)
<!-- /video -->

**代码**：起点 [start](start) ｜ 完成 [final](final)

> 起点是新工程 Counter 的默认模板。这一课删掉模板，从零写一个计数器。

## 本课目标

- 知道什么是状态（state）：会变、并且变了界面要跟着变的数据
- 分清 StatelessWidget 和 StatefulWidget，会写 StatefulWidget 和它的 State 类
- 理解 setState 做了什么：改数据，并让 Flutter 重新运行 build

## 1 什么是状态

计数器上的数字、开关是否打开、输入框里的文字，都是**状态**：它们会变，而且变了界面要跟着变。

- **StatelessWidget**：没有状态，创建出来就不会自己变；
- **StatefulWidget**：有自己的状态，状态变了会重新画。

## 2 写一个有状态 Widget

StatefulWidget 分成两个类：Widget 本身只负责创建 State，状态和 build 都放在 State 类里。

```dart
class CounterPage extends StatefulWidget {
  const CounterPage({super.key});

  @override
  State<CounterPage> createState() => _CounterPageState();
}

class _CounterPageState extends State<CounterPage> {
  int _count = 0;
```

`_count` 前面的下划线表示它只在这个文件里用。界面上一个大数字，下面是减一、加一和重置按钮：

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

<!-- img: counter.png — 手机上的计数器 -->

## 3 setState 做了什么

改状态要放进 `setState` 里：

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

`setState` 做两件事：先执行里面的代码改数据，再告诉 Flutter“状态变了”，Flutter 就会重新运行 `build`，这叫**重建**（rebuild）。新的 `build` 读到新的 `_count`，屏幕就更新了。

<!-- img: state-rebuild.png — setState → build → 屏幕更新的流程 -->

## 4 易错点

- **忘了调用 setState**：直接写 `_count += delta;`，数据确实变了（打印出来在涨），但 Flutter 不知道，界面不动。
- **把状态写进 build**：在 `build` 里写 `int count = 0;`，每次重建都会重新变回 0，数字永远加不上去。状态要放在 State 类的字段里。

## 小结

- 状态是会变、变了界面要跟着变的数据
- StatefulWidget 分两个类，状态放在 State 里
- 改状态要放进 setState，Flutter 才会重新 build

## 本课术语

| 中文 | English |
|---|---|
| 状态 | state |
| 有状态 Widget | StatefulWidget |
| setState | setState |
| 重建 | rebuild |

## 让 AI 来做

> 写一个 StatefulWidget 计数器：一个大数字，加一、减一和重置三个按钮，改数字时用 setState。

## 课后练习

1. 数字大于等于 10 时，让它变成红色。
