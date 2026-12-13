# 19 Provider 入门

English: [README.md](README.md)

<!-- video -->
**视频**：[Bilibili](https://www.bilibili.com/video/BV1UNC2zqEEL) · [YouTube](https://youtu.be/fLA3E6iPY2A)
<!-- /video -->

**代码**：起点 [start](start) ｜ 完成 [final](final)

## 本课目标

- 明白为什么需要状态管理（state management）：回调和返回值一层层传，越来越乱
- 用 ChangeNotifier 写一个 HabitStore，数据变了就 notifyListeners
- 用 ChangeNotifierProvider 把它放到 Widget 树最上面
- 分清 `context.watch` 和 `context.read`

## 1 为什么要状态管理

现在数据在首页：回调往下传，结果往回带。页面一多，一层层传下去就乱了。

换个思路：把数据放进一个**存储**（store），放在 Widget 树的最上面。谁要用就去拿，数据一变，用到它的地方自动刷新。

<!-- img: provider.png — 回调层层传 vs. 从 Store 直接拿 -->

## 2 写 HabitStore

先装 `provider` 包（第 22 课细讲怎么装包）：

```powershell
flutter pub add provider
```

**ChangeNotifier** 是一个会“通知”的类：数据改完，调用 **notifyListeners**，正在听它的 Widget 就会重建。把习惯列表和打卡、添加的逻辑都搬进 `lib/state/habit_store.dart`：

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

`habits` 返回一个不能修改的列表，外面只能通过 `add`、`checkIn` 改数据——这样每次改动都一定会通知。

## 3 提供与读取

`ChangeNotifierProvider` 把 Store 放到树的最上面：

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

下面任何 Widget 都能拿到它，有两种拿法：

- **watch**：拿到数据，并且数据变了就重建。写在 `build` 里：

```dart
    final store = context.watch<HabitStore>();
    final habits = store.habits;
```

- **read**：只拿一下，不跟着重建。写在点击事件里：

```dart
        onPressed: done
            ? null
            : () => context.read<HabitStore>().checkIn(habit),
```

## 4 删掉回调

有了 Store，就不用一路传回调了：

- `HomePage` 变成 StatelessWidget，不再自己存列表；
- `HabitTile` 不再需要 `onCheckIn`，只要一个 `habit`：

```dart
  const HabitTile({super.key, required this.habit});
```

- 添加页保存时直接 `add` 进 Store，再关掉页面，不用把结果带回去：

```dart
    context.read<HabitStore>().add(habit);
    Navigator.pop(context);
```

在手机上试：打卡、添加，和上一课一样正常，但代码清爽多了。

<!-- img: provider-app.png — 用 Provider 后的首页，功能不变 -->

## 5 易错点

- 改完数据忘了 `notifyListeners`：数据其实改了，但没人知道，界面一动不动。
- 在点击事件里用 `watch`：记住，`build` 里用 watch，点击事件里用 read。

## 小结

- 数据放进 ChangeNotifier 写的 Store，改完 notifyListeners
- ChangeNotifierProvider 把 Store 放到最上面
- build 里 watch，点击事件里 read

## 本课术语

| 中文 | English |
|---|---|
| 状态管理 | state management |
| Provider | Provider |
| ChangeNotifier | ChangeNotifier |
| 通知 | notifyListeners |
| 存储 | store |

## 让 AI 来做

> 用 provider 包把习惯列表搬进一个 ChangeNotifier 的 HabitStore，首页用 context.watch 读，打卡和添加用 context.read 调用，删掉原来的回调。

## 课后练习

1. 在 AppBar 里显示习惯总数，同样从 Store 读。
