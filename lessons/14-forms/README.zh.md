# 14 输入框与表单

English: [README.md](README.md)

<!-- video -->
**视频**：[Bilibili](https://www.bilibili.com/video/BV18dkZzuE9u) · [YouTube](https://youtu.be/KCi1XWMeCPQ)
<!-- /video -->

**代码**：起点 [start](start) ｜ 完成 [final](final)

## 本课目标

- 用 TextFormField 和 InputDecoration 做输入框（text field）
- 用 TextEditingController 读出输入的内容，并且记得 dispose
- 用 Form 和 validator 做表单校验（form validation）
- 提交后清空输入、收起键盘

## 1 输入框

在联系人列表下面加两个输入框：名字和电话。`InputDecoration` 给输入框加上标签文字：

```dart
                    TextFormField(
                      controller: _nameController,
                      decoration: const InputDecoration(labelText: 'Name'),
```

列表放进 `Expanded`，输入区放进 `SafeArea`，避开屏幕底部的横条。

## 2 读取输入

**控制器**（controller）连着一个输入框：`.text` 读出内容，`.clear()` 清空。控制器要在页面销毁时**释放**（dispose）：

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

## 3 表单校验

`Form` 把一组输入框包在一起。每个输入框的 `validator` 返回出错提示，或者返回 `null` 表示没问题：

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

点 Add contact 时，`_formKey.currentState!.validate()` 一次检查全部，有错就停：

```dart
  void _addContact() {
    if (!_formKey.currentState!.validate()) return;
    final name = _nameController.text.trim();
    setState(() {
      _names.insert(0, name);
      phones[name] = _phoneController.text.trim();
    });
```

<!-- img: validate.png — 输入框下面显示红色的出错提示 -->

## 4 收起键盘

添加成功后，清空两个输入框，再让输入框失去**焦点**（focus），键盘就收起来了：

```dart
    _nameController.clear();
    _phoneController.clear();
    FocusScope.of(context).unfocus();
```

Scaffold 会自动给键盘让出位置，输入框不会被挡住。

## 5 易错点

忘了 `dispose` 不会马上报错，但页面开开关关，内存会越占越多。记住：有 Controller 的地方，就有 dispose。

## 小结

- TextFormField + 控制器读取输入，用完 dispose
- Form + validator 校验，`validate` 一次查全部
- 提交后 `clear` 清空、`unfocus` 收起键盘

## 本课术语

| 中文 | English |
|---|---|
| 输入框 | text field |
| 控制器 | controller |
| 表单校验 | form validation |
| 焦点 | focus |
| 释放 | dispose |

## 让 AI 来做

> 在列表下面加一个 Form：名字不能为空，电话至少 7 位，校验通过后加到列表最前面并收起键盘。

## 课后练习

1. 给电话输入框设置数字键盘（`keyboardType: TextInputType.phone`）。
