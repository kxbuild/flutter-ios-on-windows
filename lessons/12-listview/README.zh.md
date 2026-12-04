# 12 ListView 列表

English: [README.md](README.md)

<!-- video -->
**视频**：[Bilibili](https://www.bilibili.com/video/BV1HMkpzsEY5) · [YouTube](https://youtu.be/VYf5jxurZVo)
<!-- /video -->

**代码**：起点 [start](start) ｜ 完成 [final](final)

> 起点是新工程 Contacts 的默认模板。第 12–15 课一直在这个联系人小 App 上做。

## 本课目标

- 用 ListView 显示一个能滚动的列表
- 明白长列表为什么要用 `ListView.builder`（按需构建）
- 用 ListTile 和分隔线排出整齐的列表行

## 1 第一个列表

**ListView** 就是一个能滚动的 Column。最简单的写法是把几行直接写进 `children`：写死三个联系人，在手机上就能上下滑动。

## 2 按需构建

联系人有 100 个、1000 个的时候，一次把每一行都建出来很浪费——屏幕上一次只看得到十几行。`ListView.builder`（或带分隔线的 `ListView.separated`）只告诉它一共多少行、怎么建第 `index` 行，Flutter 滑到哪儿才建到哪儿，这叫**按需构建**。

先生成 100 个名字：

```dart
final names = List.generate(100, (i) => 'Contact ${i + 1}');
```

<!-- img: builder.png — 按需构建示意图：只建屏幕上看得到的行 -->

## 3 ListTile 与分隔线

**ListTile** 排好了一行列表的四个位置：左边 `leading`、标题 `title`、副标题 `subtitle`、右边 `trailing`。`separatorBuilder` 在每两行之间放一条分隔线：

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

<!-- img: contacts.png — 100 个联系人的列表 -->

## 4 易错点

把 ListView 直接放进 Column 里，会报错说高度无限。原因是第 07 课的约束规则：Column 给子 Widget 的高度没有上限，而 ListView 想占满所有高度。解决办法是用 `Expanded` 包住 ListView，把 Column 剩下的高度明确交给它。

## 小结

- ListView 是能滚动的列表
- 长列表用 `ListView.builder`，按需构建
- ListTile 排好了图标、标题、副标题、右侧四个位置

## 本课术语

| 中文 | English |
|---|---|
| 列表 | ListView |
| 按需构建 | build on demand |
| 列表行 | ListTile |
| 分隔线 | Divider |

## 让 AI 来做

> 用 ListView.separated 显示 100 个联系人，每行是带图标、电话和右箭头的 ListTile。

## 课后练习

1. 给每一行加一个首字母头像（`CircleAvatar`），代替人像图标。
