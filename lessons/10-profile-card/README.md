# 10 Mini project: a profile card

中文：[README.zh.md](README.zh.md)

<!-- video -->
**Video**: [Bilibili](https://www.bilibili.com/video/BV1GH1zzhERR) · [YouTube](https://youtu.be/TLeNECpw0YA)
<!-- /video -->

**Code**: [start](start) | [final](final)

> The starting point is the default template of a new project, ProfileCard. This lesson pulls the basics together into a profile card you can like.

## Goals

- Combine the layout, styles, icons, and state from the basics into a complete one-page app
- Pull a repeated row out into a small widget (ContactRow) to keep build readable
- Make a like button that toggles with setState

## 1 Basics recap

- The widget tree: widgets inside widgets;
- Text, Icon, Image, and TextStyle;
- Row, Column, Stack, Expanded; constraints go down, sizes go up;
- StatefulWidget and setState.

## 2 The layout

The outside is a **Card**; inside, a `Column` stacks the avatar, name, location, and bio, with `SizedBox` gaps.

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

In `main`, `colorSchemeSeed` sets a main color for the whole app; themes come in lesson 21.

```dart
      theme: ThemeData(colorSchemeSeed: Colors.indigo),
```

## 3 Styles and contact rows

A **Divider** separates the bio from three contact rows. The rows look the same: an icon, a gap, some text. Instead of writing that three times, **extract a widget**, `ContactRow`:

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

Now each row is one line:

```dart
            const ContactRow(icon: Icons.email, text: 'ada@example.com'),
            const ContactRow(icon: Icons.phone, text: '+44 20 7946 0000'),
            const ContactRow(icon: Icons.language, text: 'ada.example.com'),
```

## 4 The like button

A like is state: tap and the heart fills and the count goes up; tap again to undo. So `ProfileCard` is a StatefulWidget:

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

`_liked ? 1 : -1` is a **conditional expression**: the first value if the condition holds, otherwise the second. The icon switches the same way:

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

<!-- img: profile-card.png — the card on the phone, with a filled heart after liking -->

## Summary

- A page = layout + styles + state
- Pull repeated UI into small widgets to keep build readable
- Conditional expressions switch what's shown based on state

## Key terms

| English | 中文 |
|---|---|
| Card | 卡片 |
| Divider | 分隔线 |
| conditional expression | 条件表达式 |
| extract widget | 拆分 Widget |

## Ask AI

> Pull these three repeated contact rows out into a StatelessWidget called ContactRow, with named parameters for the icon and the text.

## Exercises

1. Make your own profile card, take a screenshot, and share it with #FlutterDaily.
