# 24 本地保存数据

English: [README.md](README.md)

<!-- video -->
**视频**：[Bilibili](https://www.bilibili.com/video/BV1d4Uaz9Eag) · [YouTube](https://youtu.be/VXK5y5ahLTQ)
<!-- /video -->

**代码**：起点 [start](start) ｜ 完成 [final](final)

## 本课目标

- 明白对象和 JSON 之间怎么互相转换
- 会用 shared_preferences 把数据存在手机上
- 会在启动时异步加载数据、数据变了自动保存

到上一课为止，关掉 App 再打开，添加的习惯就没了。这一课让数据留在手机上。

## 1 对象和 JSON

手机上能存的是文字，不是 Dart 对象。所以要先把对象变成 JSON 文字，这一步叫序列化（serialization）；读回来时再从 JSON 变回对象。一个习惯存成 JSON 长这样：

```json
{"id": "1", "name": "Drink water", "iconKey": "water",
 "createdAt": "2026-11-19T08:00:00.000",
 "checkIns": ["2026-11-19T00:00:00.000"]}
```

在 `lib/models/habit.dart` 里加两个方法。`toJson` 把对象变成 Map，日期用 `toIso8601String()` 存成文字：

```dart
Map<String, dynamic> toJson() => {
  'id': id,
  'name': name,
  'iconKey': iconKey,
  'createdAt': createdAt.toIso8601String(),
  'checkIns': [for (final day in checkIns) day.toIso8601String()],
};
```

`Habit.fromJson` 反过来，用 `DateTime.parse` 把文字解析回日期：

```dart
factory Habit.fromJson(Map<String, dynamic> json) => Habit(
  id: json['id'] as String,
  name: json['name'] as String,
  iconKey: json['iconKey'] as String,
  createdAt: DateTime.parse(json['createdAt'] as String),
  checkIns: [
    for (final day in json['checkIns'] as List) DateTime.parse(day as String),
  ],
);
```

## 2 shared_preferences

shared_preferences 是一个插件包，用来在手机上存简单的键值数据，适合本地存储（local storage）这种少量数据。安装：

```powershell
flutter pub add shared_preferences
```

用法就三步：拿到实例、存、取。它的方法都是异步的，所以要 `await`：

```dart
final prefs = await SharedPreferences.getInstance();
await prefs.setString('habits', text);
prefs.getString('habits');
```

它带 iOS 原生代码，装完要停止运行，重新 Build & Run（第 22 课讲过）。

## 3 加载与保存

打开 `lib/state/habit_store.dart`。先把写死的三条假数据删掉，列表从空开始，再加一个 `loaded` 标记：

```dart
static const _storageKey = 'habits';

final List<Habit> _habits = [];
bool _loaded = false;

/// False until the saved habits have been read.
bool get loaded => _loaded;
```

`load` 读出保存的文字，`jsonDecode` 成列表，再逐个 `fromJson`：

```dart
Future<void> load() async {
  final prefs = await SharedPreferences.getInstance();
  final saved = prefs.getString(_storageKey);
  if (saved != null) {
    final list = jsonDecode(saved) as List;
    _habits.addAll([
      for (final item in list) Habit.fromJson(item as Map<String, dynamic>),
    ]);
  }
  _loaded = true;
  notifyListeners();
}
```

`_save` 正好反过来。再写一个 `_changed`，先刷新界面再保存：

```dart
Future<void> _save() async {
  final prefs = await SharedPreferences.getInstance();
  final list = [for (final habit in _habits) habit.toJson()];
  await prefs.setString(_storageKey, jsonEncode(list));
}

/// Every change is shown right away and then saved.
void _changed() {
  notifyListeners();
  _save();
}
```

然后把 `add`、`update`、`remove`、`checkIn` 里的 `notifyListeners()` 都换成 `_changed()`。

最后，`main.dart` 里创建 HabitStore 后马上加载：

```dart
create: (context) => HabitStore()..load(),
```

加载要一点时间，首页在加载完之前先显示转圈：

```dart
body: !store.loaded
    ? const Center(child: CircularProgressIndicator())
    : habits.isEmpty
    ? const EmptyState()
```

## 4 重启验证

假数据删掉了，第一次打开是空的。添加两个习惯、打个卡，然后停止调试，再点一次 Build & Run。调试版的 App 不能直接从主屏幕打开，所以用重新运行来模拟“重启”。习惯和打卡记录都还在。

<!-- img: after-restart.png — 重新运行后习惯和打卡都还在 -->

## 易错点：日期不能直接存

`DateTime` 不能直接交给 `jsonEncode`，会报错。存的时候用 `toIso8601String()` 变成文字，读的时候用 `DateTime.parse` 变回来。

## 小结

- 对象 → `toJson` → `jsonEncode` 变成文字存起来；读回来反着做
- shared_preferences 存简单的键值数据，方法都是异步的
- 启动时 `load`，每次改动后 `_save`

## 本课术语

| 中文 | English |
|---|---|
| JSON | JSON |
| 序列化 | serialization |
| 本地存储 | local storage |
| shared_preferences | shared_preferences |

## 让 AI 来做

> 给 Habit 加 toJson 和 fromJson，用 shared_preferences 在 HabitStore 里保存和加载习惯列表，启动时加载，每次改动后保存。

## 课后练习

1. 在首页右上角加一个按钮，清空所有习惯（同时清掉保存的数据）。
