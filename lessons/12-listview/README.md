# 12 Lists with ListView

中文：[README.zh.md](README.zh.md)

<!-- video -->
**Video**: [Bilibili](https://www.bilibili.com/video/BV1HMkpzsEY5) · [YouTube](https://youtu.be/VYf5jxurZVo)
<!-- /video -->

**Code**: [start](start) | [final](final)

> The starting point is the default template of a new project, Contacts. Lessons 12–15 all build on this small contacts app.

## Goals

- Show a scrolling list with ListView
- See why long lists use `ListView.builder` (build on demand)
- Lay out tidy rows with ListTile and dividers

## 1 Your first list

A **ListView** is a Column that scrolls. The simplest form puts rows straight into `children`: three hard-coded contacts that you can scroll on the phone.

## 2 Build on demand

With 100 or 1000 contacts, building every row up front is wasteful; only a dozen fit on screen. `ListView.builder` (or `ListView.separated`, with dividers) only needs the row count and how to build row `index`; Flutter builds rows as you scroll to them. That's **building on demand**.

First, generate 100 names:

```dart
final names = List.generate(100, (i) => 'Contact ${i + 1}');
```

<!-- img: builder.png — build on demand: only the visible rows are built -->

## 3 ListTile and dividers

A **ListTile** lays out a row's four spots: `leading` on the left, `title`, `subtitle`, and `trailing` on the right. `separatorBuilder` puts a divider between rows:

```dart
      body: ListView.separated(
        itemCount: names.length,
        separatorBuilder: (context, index) => const Divider(height: 1),
        itemBuilder: (context, index) {
          return ListTile(
            leading: const Icon(Icons.person),
            title: Text(names[index]),
            subtitle: Text('555-${1000 + index}'),
            trailing: const Icon(Icons.chevron_right),
          );
        },
      ),
```

<!-- img: contacts.png — the list of 100 contacts -->

## 4 Common mistake

A ListView placed directly in a Column throws an error about unbounded height. That's lesson 07's constraint rule: a Column gives its children no height limit, while a ListView wants all the height there is. Wrap the ListView in `Expanded` to hand it the Column's remaining height.

## Summary

- ListView is a scrolling list
- Long lists use `ListView.builder` to build on demand
- ListTile lays out an icon, title, subtitle, and trailing widget

## Key terms

| English | 中文 |
|---|---|
| ListView | 列表 |
| build on demand | 按需构建 |
| ListTile | 列表行 |
| Divider | 分隔线 |

## Ask AI

> Use ListView.separated to show 100 contacts, each row a ListTile with an icon, a phone number, and a right arrow.

## Exercises

1. Give each row an initial-letter avatar (`CircleAvatar`) instead of the person icon.
