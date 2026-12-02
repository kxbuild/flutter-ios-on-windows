# 10 小练习：个人名片

English: [README.md](README.md)

<!-- video -->
**视频**：[Bilibili](https://www.bilibili.com/video/BV1GH1zzhERR) · [YouTube](https://youtu.be/TLeNECpw0YA)
<!-- /video -->

**代码**：起点 [start](start) ｜ 完成 [final](final)

> 起点是新工程 ProfileCard 的默认模板。这一课综合入门篇，做一张可以点赞的名片。

## 本课目标

- 把入门篇学的布局、样式、图标、状态串起来，独立做出一个完整的单页 App
- 学会把重复的一行界面拆成小 Widget（ContactRow），让 build 保持好读
- 用 setState 做一个能切换的点赞按钮

## 1 入门篇回顾

- Widget 树：一层套一层；
- Text、Icon、Image 和 TextStyle；
- Row、Column、Stack、Expanded，约束向下、尺寸向上；
- StatefulWidget 和 setState。

## 2 搭版面

外面是一张**卡片**（Card），里面用 `Column` 竖着放：头像、名字、所在地、简介，中间用 `SizedBox` 留空。

```dart
    return Card(
      margin: const EdgeInsets.all(24),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const CircleAvatar(
              radius: 48,
              child: Text('AL', style: TextStyle(fontSize: 32)),
            ),
```

`main` 里用 `colorSchemeSeed` 给整个 App 定了一个主色，第 21 课细讲主题。

```dart
      theme: ThemeData(colorSchemeSeed: Colors.indigo),
```

## 3 加样式和联系方式

简介下面用一条**分隔线**（Divider）隔开，再放三行联系方式。三行长得一样：图标、空隙、文字。与其写三遍，不如**拆分 Widget**，做一个 `ContactRow`：

```dart
class ContactRow extends StatelessWidget {
  const ContactRow({super.key, required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [Icon(icon, size: 20), const SizedBox(width: 12), Text(text)],
      ),
    );
  }
}
```

用起来每行只要一句：

```dart
            const ContactRow(icon: Icons.email, text: 'ada@example.com'),
            const ContactRow(icon: Icons.phone, text: '+44 20 7946 0000'),
            const ContactRow(icon: Icons.language, text: 'ada.example.com'),
```

## 4 点赞按钮

点赞是状态：点一下变成实心、数字加一，再点一下取消。所以 `ProfileCard` 是一个 StatefulWidget：

```dart
  bool _liked = false;
  int _likes = 41;

  void _toggleLike() {
    setState(() {
      _liked = !_liked;
      _likes += _liked ? 1 : -1;
    });
  }
```

`_liked ? 1 : -1` 是**条件表达式**：条件成立取前一个，否则取后一个。图标也用它切换：

```dart
            TextButton.icon(
              onPressed: _toggleLike,
              icon: Icon(
                _liked ? Icons.favorite : Icons.favorite_border,
                color: Colors.pink,
              ),
              label: Text('$_likes likes'),
            ),
```

<!-- img: profile-card.png — 手机上的名片，点赞后红心变实心 -->

## 小结

- 一个页面 = 布局 + 样式 + 状态
- 重复的界面拆成小 Widget，build 保持好读
- 条件表达式根据状态切换显示

## 本课术语

| 中文 | English |
|---|---|
| 卡片 | Card |
| 分隔线 | Divider |
| 条件表达式 | conditional expression |
| 拆分 Widget | extract widget |

## 让 AI 来做

> 把这三行重复的联系方式拆成一个 StatelessWidget 叫 ContactRow，用命名参数传图标和文字。

## 课后练习

1. 做一张你自己的名片，截图带上话题 #Flutter打卡 晒出来。
