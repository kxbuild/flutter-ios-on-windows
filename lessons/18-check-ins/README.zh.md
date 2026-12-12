# 18 打卡与状态提升

English: [README.md](README.md)

<!-- video -->
**视频**：[Bilibili](https://www.bilibili.com/video/BV1p4ywzBEqb) · [YouTube](https://youtu.be/OpwaZYJ763U)
<!-- /video -->

**代码**：起点 [start](start) ｜ 完成 [final](final)

## 本课目标

- 在模型里写打卡（check-in）和连续天数（streak）的逻辑，日期只比年月日
- 把列表行拆成 HabitTile，用回调（callback）把“打卡了”告诉父级
- 理解状态提升（lifting state up）：几个 Widget 都要用的状态，放到它们共同的上一层

## 1 打卡按钮

打卡的逻辑写在 `Habit` 模型里：今天打过没有，以及打卡一次。

```dart
  bool isDoneOn(DateTime day) =>
      checkIns.any((checkIn) => DateUtils.isSameDay(checkIn, day));

  void checkIn(DateTime day) {
    if (!isDoneOn(day)) checkIns.add(DateUtils.dateOnly(day));
  }
```

列表的每一行拆成 `HabitTile`（`widgets/habit_tile.dart`），右边是打卡按钮：没打卡时是空心圆，打过之后变成绿色对勾，并且按钮禁用。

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

## 2 连续天数

连续天数这样算：从今天往前，一天一天数；今天还没打卡，就从昨天开始数；遇到没打卡的那天就停。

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

`HabitTile` 的副标题显示它：

```dart
      subtitle: Text(streak == 0 ? 'Start today' : '$streak day streak'),
```

<!-- img: check-in.png — 打卡后的绿色对勾和连续天数 -->

## 3 状态提升

首页顶部要显示“今天完成了几个”，它要知道每个习惯有没有打卡；列表里的每一行也要知道。几个 Widget 都要用的状态，就放到它们**共同的上一层**——这里是 `HomePage`。这就是**状态提升**。

<!-- img: lift-state.png — 状态提升示意图：状态放在 HomePage，向下传给 TodayHeader 和 HabitTile -->

`HabitTile` 自己不改数据，只负责显示，点按钮时通过回调 `onCheckIn` 告诉父级：

```dart
class HabitTile extends StatelessWidget {
  const HabitTile({super.key, required this.habit, required this.onCheckIn});

  final Habit habit;
  final VoidCallback onCheckIn;
```

真正改数据的是 `HomePage`，用 `setState` 改完，顶部和列表一起刷新：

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

## 4 易错点

`DateTime` 带着时、分、秒。同一天的早上和晚上，用 `==` 比是不相等的。比“是不是同一天”，用 `DateUtils.isSameDay`；存打卡日期时用 `DateUtils.dateOnly` 去掉时分秒。

<!-- img: same-day.png — 同一天的两个时间用 == 比较不相等 -->

## 小结

- 打卡和连续天数的逻辑写在模型里，日期用 isSameDay 比
- 子 Widget 只显示，用回调通知父级
- 几个 Widget 都要用的状态，提升到共同的上一层

## 本课术语

| 中文 | English |
|---|---|
| 打卡 | check-in |
| 连续天数 | streak |
| 状态提升 | lifting state up |
| 回调 | callback |

## 让 AI 来做

> 给 Habit 加打卡和连续天数的方法，日期用 DateUtils.isSameDay 比；HabitTile 用回调通知首页打卡，状态提升到 HomePage，顶部显示今天完成几个。

## 课后练习

1. 让已经打卡的习惯再点一次可以取消今天的打卡。
