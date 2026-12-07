# 13 Dart basics: collections

中文：[README.zh.md](README.zh.md)

<!-- video -->
**Video**: [Bilibili](https://www.bilibili.com/video/BV1RGkDzsEDH) · [YouTube](https://youtu.be/Fpv3AKAAcp8)
<!-- /video -->

**Code**: [start](start) | [final](final)

> The practice file is `bin/collections.dart`, run with `dart run bin/collections.dart`; the app uses all three collections too.

## Goals

- Tell List, Set, and Map apart, and what each is good for
- Read the common `map`, `where`, `firstWhere`, and `sort`
- Use the spread operator, collection if, and collection for inside widgets

## 1 Three collections

A collection holds a group of values:

- **List**: ordered, can repeat;
- **Set**: no duplicates, good for "is it in there?";
- **Map**: key → value, look things up by name.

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

## 2 Common methods

- `map`: change each one;
- `where`: keep only the matching ones;
- `firstWhere`: find the first match;
- `sort`: sort.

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

Lists can also contain spreads (`...`), `if`, and `for`:

```dart
  final everyone = [
    ...sorted,
    if (showAdmin) 'Admin',
    for (var i = 1; i <= 2; i++) 'Guest $i',
  ];
```

## 3 In widgets

Back to the contacts app. Phones live in a Map (name → phone), favorites in a Set, both generated with collection for:

```dart
final phones = {for (var i = 1; i <= 100; i++) 'Contact $i': '555-${1000 + i}'};
final favorites = {for (var i = 3; i <= 100; i += 10) 'Contact $i'};
```

A star button in the AppBar toggles "favorites only", and `where` keeps the favorites:

```dart
    final shown = _favoritesOnly
        ? _names.where((name) => favorites.contains(name)).toList()
        : _names;
```

Collection if shows a banner at the top only in "favorites only" mode:

```dart
          if (_favoritesOnly)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              color: Colors.amber.shade100,
              child: Text('Showing ${shown.length} favorites'),
            ),
```

<!-- img: favorites.png — the favorites-only list with the banner -->

## 4 Common mistake

`map` and `where` don't return a List but an `Iterable` (a sequence you can walk through). To use it as a List, add `.toList()`.

## Summary

- List is ordered, Set has no duplicates, Map looks up values by key
- `map` changes, `where` filters; remember `toList`
- Lists can contain spreads, if, and for

## Key terms

| English | 中文 |
|---|---|
| collection | 集合 |
| List | 列表 |
| Set | 集 |
| Map | 映射 |
| spread operator | 展开运算符 |

## Ask AI

> Keep favorite contacts in a Set, add a star button to the AppBar, and on tap show only favorites using where.

## Exercises

1. Sort the contacts alphabetically by name (hint: `sort`).
