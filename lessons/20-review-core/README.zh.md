# 20 复习与挑战：核心篇

English: [README.md](README.md)

<!-- video -->
**视频**：[Bilibili](https://www.bilibili.com/video/BV1g7CRzaEzv) · [YouTube](https://youtu.be/lAF7vhcz63Q)
<!-- /video -->

**代码**：起点 [start](start) ｜ 完成 [final](final)

## 本课目标

- 串起核心篇：按钮手势、列表、集合、表单、页面跳转、状态提升、Provider
- 自己动手给 HabitDaily 加上左滑删除和点按编辑
- 学会复用页面：同一个表单页，既能添加，也能编辑

## 1 核心篇回顾

第 11–19 课我们学了：按钮和手势、ListView 列表、Dart 集合、输入框和表单、页面跳转与传值，然后开工 HabitDaily：首页列表、添加习惯、打卡和状态提升，最后用 Provider 把习惯列表放进 HabitStore，哪个页面需要就从里面读。

这一课不讲新东西，用学过的知识完成一个挑战。

<!-- img: core-recap.png — 核心篇知识点一览 -->

## 2 挑战：删除和编辑

先自己试一试，再看下面的参考做法：

- 左滑一个习惯，把它删掉
- 点一个习惯，打开页面修改名字和图标

提示：左滑用 `Dismissible`；`AddHabitPage` 加一个可选的 `habit` 参数，传了就是编辑；`HabitStore` 加 `remove` 和 `update` 两个方法。

## 3 左滑删除

先给 `HabitStore`（`lib/state/habit_store.dart`）加删除和修改的方法，改完都要 `notifyListeners()`，界面才会刷新：

```dart
void update(Habit habit, {required String name, required String iconKey}) {
  habit
    ..name = name
    ..iconKey = iconKey;
  notifyListeners();
}

void remove(Habit habit) {
  _habits.remove(habit);
  notifyListeners();
}
```

然后在首页（`lib/pages/home_page.dart`）的 `itemBuilder` 里，把每一行包进 `Dismissible`。`direction` 限定只能从右往左滑，`background` 是滑开时露出来的红色背景，`onDismissed` 在滑走后调用 `remove`：

```dart
itemBuilder: (context, index) {
  final habit = habits[index];
  return Dismissible(
    key: ValueKey(habit.id),
    direction: DismissDirection.endToStart,
    background: Container(
      color: Colors.red,
      alignment: Alignment.centerRight,
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: const Icon(Icons.delete, color: Colors.white),
    ),
    onDismissed: (_) =>
        context.read<HabitStore>().remove(habit),
    child: HabitTile(habit: habit),
  );
},
```

保存后在手机上左滑一行，它就消失了，顶部的“今日完成”也跟着变。

<!-- img: swipe-delete.png — 左滑露出红色删除背景 -->

## 4 编辑习惯

编辑和添加用的是同一个表单，没必要再写一个页面。给 `AddHabitPage` 加一个可选参数 `habit`：

```dart
const AddHabitPage({super.key, this.habit});

/// The habit to edit, or null to add a new one.
final Habit? habit;
```

页面第一次创建时，`initState` 把要编辑的习惯填进表单：

```dart
@override
void initState() {
  super.initState();
  final habit = widget.habit;
  if (habit != null) {
    _nameController.text = habit.name;
    _iconKey = habit.iconKey;
  }
}
```

保存时看 `widget.habit`：是 null 就新建，否则调用 `update`。标题也跟着变：

```dart
appBar: AppBar(
  title: Text(widget.habit == null ? 'New habit' : 'Edit habit'),
),
```

最后在 `HabitTile` 里加上点按事件，打开编辑页：

```dart
onTap: () => Navigator.push(
  context,
  MaterialPageRoute(builder: (context) => AddHabitPage(habit: habit)),
),
```

<!-- img: edit-habit.png — 编辑页标题显示 Edit habit，表单里是原来的名字 -->

## 5 易错点：Dismissible 的 key 要唯一

`key` 用来认出“滑掉的是哪一行”。如果写成 `ValueKey(habit.name)`，两个习惯同名时就会认错，甚至报错。所以要用不会重复的 `id`——这也是第 17 课新建习惯时要生成 id 的原因。

## 小结

- 左滑删除用 `Dismissible`，`key` 用唯一的 id
- 一个表单页靠可选参数 `habit` 同时负责添加和编辑，`initState` 负责填入旧值
- 改数据的逻辑都放在 `HabitStore` 里，改完 `notifyListeners()`

## 本课术语

| 中文 | English |
|---|---|
| 滑动删除 | swipe to delete |
| 唯一键 | key |
| 可选参数 | optional parameter |
| 初始化 | initState |

## 让 AI 来做

> 给首页的习惯加 Dismissible 左滑删除，key 用 habit.id；点一行打开 AddHabitPage 编辑，AddHabitPage 加一个可选的 habit 参数，HabitStore 加 remove 和 update。

## 课后练习

1. 删除后弹出 SnackBar，提供“撤销”（Undo）。
