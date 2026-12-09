# 15 Navigation and passing data

中文：[README.zh.md](README.zh.md)

<!-- video -->
**Video**: [Bilibili](https://www.bilibili.com/video/BV14DCvzMEiG) · [YouTube](https://youtu.be/qGTKORzfBeY)
<!-- /video -->

**Code**: [start](start) | [final](final)

## Goals

- Understand the navigation stack: push a new page, pop back to the last one
- Open a page with `Navigator.push` and pass data through its constructor
- Get a result back with `await Navigator.push`
- Handle the user going back without a result

## 1 The page stack

Pages in an app are like a stack of paper:

- **push**: a new page goes on top;
- **pop**: the top page comes off, and you're back on the one below;
- the back button and the swipe from the left edge are both pops.

The **Navigator** manages this stack, and each page is a **route**.

<!-- img: page-stack.png — the page stack diagram -->

## 2 Opening a page

Move last lesson's form to its own page, `AddContactPage` (`add_contact_page.dart`), and add a plus button to the home page that pushes it:

```dart
      floatingActionButton: FloatingActionButton(
        onPressed: _openAddPage,
        child: const Icon(Icons.add),
      ),
```

## 3 Passing data

Tapping a row opens a detail page. Which contact to show goes through the detail page's **constructor**:

```dart
  void _openDetail(String name) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) =>
            ContactDetailPage(name: name, phone: phones[name]!),
      ),
    );
  }
```

```dart
class ContactDetailPage extends StatelessWidget {
  const ContactDetailPage({super.key, required this.name, required this.phone});

  final String name;
  final String phone;
```

<!-- img: detail.png — the contact detail page -->

## 4 Getting a result

When the add page saves, the second argument of `Navigator.pop` is the result to bring back. Here it's a `MapEntry`: a pair of name → phone:

```dart
  void _save() {
    if (!_formKey.currentState!.validate()) return;
    final name = _nameController.text.trim();
    final phone = _phoneController.text.trim();
    Navigator.pop(context, MapEntry(name, phone));
  }
```

The home page puts `await` in front of push: it waits for the new page to close, then continues with the result:

```dart
  Future<void> _openAddPage() async {
    final entry = await Navigator.push<MapEntry<String, String>>(
      context,
      MaterialPageRoute(builder: (context) => const AddContactPage()),
    );
    if (entry == null) return;
    setState(() {
      _names.insert(0, entry.key);
      phones[entry.key] = entry.value;
    });
  }
```

`async`/`await` is covered in lesson 23; for now, remember that `await` waits for that page to close.

## 5 Common mistake

If the user just taps back on the add page, nothing is saved, and the result is `null`. That's why `if (entry == null) return;` is needed; without it you'd add empty data to the list, or crash.

## Summary

- push opens a page, pop goes back
- Data goes over through the constructor
- pop brings a result back; await it in front of push, and check for null

## Key terms

| English | 中文 |
|---|---|
| navigation stack | 页面栈 |
| Navigator | 导航 |
| route | 路由 |
| passing data | 传参 |
| await | 异步等待 |

## Ask AI

> Move the add-contact form to its own page; on save, return the name and phone with Navigator.pop; on the home page, await the result and ignore it when there's none.

## Exercises

1. Add a delete button to the detail page that goes back to the list after deleting (hint: pop a result that means "deleted").
