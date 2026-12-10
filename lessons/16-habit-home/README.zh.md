# 16 主线开工：习惯首页

English: [README.md](README.md)

<!-- video -->
**视频**：[Bilibili](https://www.bilibili.com/video/BV1WyC7zEEQ2) · [YouTube](https://youtu.be/RE_Ke6wQI4A)
<!-- /video -->

**代码**：起点 [start](start) ｜ 完成 [final](final)

> 起点是新工程 HabitDaily 的默认模板。从这一课起，一直到第 38 课，都在这个 App 上做。

## 本课目标

- 知道 HabitDaily 最后长什么样，以及要分哪几步做出来
- 按 models / pages / widgets 规划工程目录，学会拆文件和导入（import）
- 写出 Habit 模型（model）类，用假数据（sample data）显示首页列表
- 列表为空时显示空状态（empty state）

## 1 我们要做的 App

HabitDaily 是一个习惯打卡 App：添加习惯、每天打卡、看连续天数和打卡日历，数据存在手机上，每天提醒你，最后上架 App Store。接下来的课程会一步步把这些功能加上去。

<!-- img: habitdaily-roadmap.png — HabitDaily 的功能路线图 -->

## 2 工程结构

代码多起来以后，全写在 `main.dart` 里就找不到了。先建三个文件夹：

| 文件夹 | 放什么 |
|---|---|
| `lib/models/` | 数据：习惯长什么样 |
| `lib/pages/` | 一整个页面 |
| `lib/widgets/` | 可以复用的小 Widget |

`main.dart` 只负责启动 App：

```dart
import 'package:flutter/material.dart';

import 'pages/home_page.dart';

void main() {
  runApp(const HabitDailyApp());
}
```

## 3 习惯模型

**模型**就是描述一样东西的类。一个习惯有：编号、名字、图标、创建时间，还有每次打卡的日期：

```dart
class Habit {
  Habit({
    required this.id,
    required this.name,
    required this.iconKey,
    required this.createdAt,
    List<DateTime>? checkIns,
  }) : checkIns = checkIns ?? [];

  final String id;
  String name;
  String iconKey;
  final DateTime createdAt;
  final List<DateTime> checkIns;

  IconData get icon => habitIcons[iconKey] ?? Icons.check_circle;
}
```

不会变的字段用 `final`；名字和图标以后能编辑，所以不加。图标只存一个短名字（`iconKey`），再从一张图标表里查出真正的图标——这样以后保存到手机上也方便。

## 4 首页列表

首页先放三条**假数据**，用 `ListView.builder` 显示：

```dart
      body: _habits.isEmpty
          ? const EmptyState()
          : ListView.builder(
              itemCount: _habits.length,
              itemBuilder: (context, index) {
                final habit = _habits[index];
                return ListTile(
                  leading: Icon(habit.icon),
                  title: Text(habit.name),
                );
              },
            ),
```

没有习惯的时候，不要留一片空白，显示一个**空状态**告诉用户下一步做什么（`widgets/empty_state.dart`）：

```dart
            Text(
              'No habits yet',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            const Text(
              'Tap + to add your first habit.',
```

<!-- img: home.png — 首页显示三个习惯 -->

## 5 易错点

- 一个文件放一个主要的类；
- 导入自己的文件用相对路径，比如 `import '../models/habit.dart';`；
- 提示找不到某个类时，先看看是不是忘了 import。

## 小结

- models / pages / widgets 分目录，一个文件一个主要的类
- 模型类描述一样东西有哪些信息
- 列表为空时显示空状态

## 本课术语

| 中文 | English |
|---|---|
| 模型 | model |
| 假数据 | sample data |
| 空状态 | empty state |
| 导入 | import |

## 让 AI 来做

> 写一个 Habit 模型类，有 id、name、iconKey、createdAt 和打卡日期列表，再做一个首页用 ListView.builder 显示习惯，列表为空时显示空状态。

## 课后练习

1. 给空状态加一个“Add habit”按钮（先不实现跳转）。
