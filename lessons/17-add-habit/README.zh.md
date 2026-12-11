# 17 添加习惯页面

English: [README.md](README.md)

<!-- video -->
**视频**：[Bilibili](https://www.bilibili.com/video/BV1wPC4zqELc) · [YouTube](https://youtu.be/KwnfcGzVN-c)
<!-- /video -->

**代码**：起点 [start](start) ｜ 完成 [final](final)

## 本课目标

- 给 HabitDaily 做一个添加习惯的页面：输入名字、选图标
- 用 Wrap 和 ChoiceChip 做一组单选的图标
- 保存时新建一个 Habit，带回首页加进列表

## 1 添加页

新建 `lib/pages/add_habit_page.dart`。表单部分和第 14 课一样：一个名字输入框，不能为空。`autofocus: true` 让页面一打开就把焦点（focus）放在输入框上，键盘直接弹出来：

```dart
            TextFormField(
              controller: _nameController,
              autofocus: true,
              decoration: const InputDecoration(
                labelText: 'Name',
                hintText: 'e.g. Drink water',
              ),
```

首页加一个加号按钮，打开添加页：

```dart
      floatingActionButton: FloatingActionButton(
        onPressed: _addHabit,
        tooltip: 'Add habit',
        child: const Icon(Icons.add),
      ),
```

## 2 选图标

图标是一组单选的小标签：**Wrap** 让它们一行放不下自动换行，**ChoiceChip** 是可以选中的小标签，collection for 按图标表生成选项——表里有几个，就生成几个：

```dart
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final entry in habitIcons.entries)
                  ChoiceChip(
                    label: Icon(entry.value),
                    showCheckmark: false,
                    selected: entry.key == _iconKey,
                    onSelected: (_) => setState(() => _iconKey = entry.key),
                  ),
              ],
            ),
```

当前选中的图标存在 `_iconKey` 里，点哪个就用 `setState` 换成哪个。

<!-- img: add-habit.png — 添加页：名字输入框和图标选项 -->

## 3 带回首页

保存时新建一个 `Habit`。每个习惯要有一个**唯一标识**（id），这里先用当前时间的微秒数：

```dart
  void _save() {
    if (!_formKey.currentState!.validate()) return;
    final habit = Habit(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      name: _nameController.text.trim(),
      iconKey: _iconKey,
      createdAt: DateTime.now(),
    );
    Navigator.pop(context, habit);
  }
```

首页用 `await` 接住，加进列表：

```dart
  Future<void> _addHabit() async {
    final habit = await Navigator.push<Habit>(
      context,
      MaterialPageRoute(builder: (context) => const AddHabitPage()),
    );
    if (habit == null) return;
    setState(() => _habits.add(habit));
  }
```

## 4 易错点

和上一课一样，用户可能直接返回。这时 `habit` 是 `null`，`if (habit == null) return;` 让我们什么都不做：打开添加页再返回，列表不变，也不报错。

## 小结

- 添加页复用表单和页面跳转
- Wrap + ChoiceChip 做单选，collection for 生成选项
- 保存时新建 Habit，pop 带回，首页 await 接住

## 本课术语

| 中文 | English |
|---|---|
| 单选标签 | ChoiceChip |
| 自动换行 | Wrap |
| 唯一标识 | id |
| 焦点 | focus |

## 让 AI 来做

> 做一个添加习惯的页面：名字不能为空，用 Wrap 和 ChoiceChip 从 habitIcons 里选图标，保存时新建 Habit 并用 Navigator.pop 带回首页。

## 课后练习

1. 限制习惯名字最多 20 个字（提示：`maxLength`）。
