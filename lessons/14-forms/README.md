# 14 Text fields and forms

中文：[README.zh.md](README.zh.md)

<!-- video -->
**Video**: [Bilibili](https://www.bilibili.com/video/BV18dkZzuE9u) · [YouTube](https://youtu.be/KCi1XWMeCPQ)
<!-- /video -->

**Code**: [start](start) | [final](final)

## Goals

- Build text fields with TextFormField and InputDecoration
- Read input with a TextEditingController, and remember to dispose it
- Validate a form with Form and validator
- Clear the fields and hide the keyboard after submitting

## 1 Text fields

Add two fields below the contacts list: name and phone. `InputDecoration` gives each a label:

```dart
                    TextFormField(
                      controller: _nameController,
                      decoration: const InputDecoration(labelText: 'Name'),
```

The list goes in an `Expanded`, and the input area in a `SafeArea`, clear of the bar at the bottom of the screen.

## 2 Reading input

A **controller** is linked to a field: `.text` reads it, `.clear()` empties it. Controllers must be **disposed** when the page goes away:

```dart
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    super.dispose();
  }
```

## 3 Validation

A `Form` groups fields together. Each field's `validator` returns an error message, or `null` when the value is fine:

```dart
                      validator: (value) =>
                          (value == null || value.trim().isEmpty)
                          ? 'Please enter a name'
                          : null,
```

```dart
                      validator: (value) => (value ?? '').trim().length < 7
                          ? 'At least 7 digits'
                          : null,
```

On Add contact, `_formKey.currentState!.validate()` checks them all at once and stops on errors:

```dart
  void _addContact() {
    if (!_formKey.currentState!.validate()) return;
    final name = _nameController.text.trim();
    setState(() {
      _names.insert(0, name);
      phones[name] = _phoneController.text.trim();
    });
```

<!-- img: validate.png — red error messages under the fields -->

## 4 Hiding the keyboard

After adding, clear both fields and take the **focus** away, and the keyboard hides:

```dart
    _nameController.clear();
    _phoneController.clear();
    FocusScope.of(context).unfocus();
```

Scaffold moves the content up for the keyboard, so the fields aren't covered.

## 5 Common mistake

Forgetting `dispose` doesn't error right away, but as pages open and close, memory use keeps growing. Rule of thumb: wherever there's a controller, there's a dispose.

## Summary

- TextFormField plus a controller reads input; dispose it when done
- Form plus validators checks input; `validate` checks them all
- After submitting, `clear` the fields and `unfocus` to hide the keyboard

## Key terms

| English | 中文 |
|---|---|
| text field | 输入框 |
| controller | 控制器 |
| form validation | 表单校验 |
| focus | 焦点 |
| dispose | 释放 |

## Ask AI

> Add a Form below the list: the name can't be empty, the phone needs at least 7 digits; when valid, add the contact to the top of the list and hide the keyboard.

## Exercises

1. Give the phone field a number keyboard (`keyboardType: TextInputType.phone`).
