# 13 Dart：集合

English: [README.md](README.md)

<!-- video -->
**视频**：[Bilibili](https://www.bilibili.com/video/BV1RGkDzsEDH) · [YouTube](https://youtu.be/Fpv3AKAAcp8)
<!-- /video -->

**代码**：起点 [start](start) ｜ 完成 [final](final)

> 练习文件是 `bin/collections.dart`，用 `dart run bin/collections.dart` 运行；App 里也用上了三种集合。

## 本课目标

- 分清 List、Set、Map：各自适合装什么样的数据
- 读懂 `map`、`where`、`firstWhere`、`sort` 这几种常用写法
- 在 Widget 里用展开运算符（spread operator）、collection if、collection for

## 1 三种集合

集合（collection）就是装一组数据的容器：

- **List**（列表）：有顺序，可以重复；
- **Set**（集）：不重复，适合问“在不在里面”；
- **Map**（映射）：键 → 值，按名字查东西。

```dart
  // List: ordered, can repeat
  final names = ['Cleo', 'Ann', 'Bob', 'Ann'];
  names.add('Dan');
  print(names.length); // 5
  print(names.first); // Cleo

  // Set: no duplicates
  final unique = names.toSet();
  print(unique); // {Cleo, Ann, Bob, Dan}
  print(unique.contains('Bob')); // true

  // Map: key -> value
  final phones = {'Ann': '555-1001', 'Bob': '555-1002'};
  phones['Cleo'] = '555-1003';
  print(phones['Bob']); // 555-1002
  print(phones.keys); // (Ann, Bob, Cleo)
```

## 2 常用方法

- `map`：每一个都变一变；
- `where`：只留下符合条件的；
- `firstWhere`：找第一个符合的；
- `sort`：排序。

```dart
  // map, where, firstWhere, sort
  final shouting = names.map((n) => n.toUpperCase()).toList();
  print(shouting);
  final shortNames = names.where((n) => n.length == 3).toList();
  print(shortNames); // [Ann, Bob, Ann, Dan]
  print(names.firstWhere((n) => n.startsWith('B'))); // Bob
  final sorted = [...unique]..sort();
  print(sorted); // [Ann, Bob, Cleo, Dan]
```

列表里还能直接写展开（`...`）、`if` 和 `for`：

```dart
  final everyone = [
    ...sorted,
    if (showAdmin) 'Admin',
    for (var i = 1; i <= 2; i++) 'Guest $i',
  ];
```

## 3 用在 Widget 里

回到联系人 App。电话用 Map 存（名字 → 电话），收藏用 Set 存，都用 collection for 生成：

```dart
final phones = {for (var i = 1; i <= 100; i++) 'Contact $i': '555-${1000 + i}'};
final favorites = {for (var i = 3; i <= 100; i += 10) 'Contact $i'};
```

AppBar 上加一个星标按钮切换“只看收藏”，用 `where` 筛出收藏的人：

```dart
    final shown = _favoritesOnly
        ? _names.where((name) => favorites.contains(name)).toList()
        : _names;
```

列表顶部用 collection if：只在“只看收藏”时显示一行提示：

```dart
          if (_favoritesOnly)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              color: Colors.amber.shade100,
              child: Text('Showing ${shown.length} favorites'),
            ),
```

<!-- img: favorites.png — 只看收藏时的列表和顶部提示 -->

## 4 易错点

`map` 和 `where` 返回的不是 List，而是 `Iterable`（一个“可以逐个取出来”的序列）。要当 List 用，记得在后面加 `.toList()`。

## 小结

- List 有顺序，Set 不重复，Map 按键查值
- `map` 变一变，`where` 筛一筛，用完记得 `toList`
- 列表里能写展开、if 和 for

## 本课术语

| 中文 | English |
|---|---|
| 集合 | collection |
| 列表 | List |
| 集 | Set |
| 映射 | Map |
| 展开运算符 | spread operator |

## 让 AI 来做

> 收藏的联系人放在一个 Set 里，AppBar 加星标按钮，点击后用 where 只显示收藏。

## 课后练习

1. 按名字的字母顺序排序联系人（提示：`sort`）。
