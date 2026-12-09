# 15 页面跳转与传值

English: [README.md](README.md)

<!-- video -->
**视频**：[Bilibili](https://www.bilibili.com/video/BV14DCvzMEiG) · [YouTube](https://youtu.be/qGTKORzfBeY)
<!-- /video -->

**代码**：起点 [start](start) ｜ 完成 [final](final)

## 本课目标

- 理解页面栈（navigation stack）：push 压入新页面，pop 回到上一页
- 用 `Navigator.push` 打开新页面，并通过构造函数传参（passing data）
- 用 `await Navigator.push` 拿回新页面的结果
- 处理用户直接返回、什么都没带回来的情况

## 1 页面栈

App 里的页面像一摞纸：

- **push**：新页面压在最上面；
- **pop**：拿掉最上面那页，回到下面一页；
- 左上角的返回按钮、从左边缘右滑返回，都是 pop。

管理这摞页面的就是**导航**（Navigator），每一页叫一个**路由**（route）。

<!-- img: page-stack.png — 页面栈示意图 -->

## 2 跳到新页面

把上一课的表单挪到一个独立的页面 `AddContactPage`（`add_contact_page.dart`），首页加一个右下角的加号按钮，点了就 push 过去：

```dart
      floatingActionButton: FloatingActionButton(
        onPressed: _openAddPage,
        child: const Icon(Icons.add),
      ),
```

## 3 传参过去

点列表里的一行，打开详情页。要显示哪个联系人，通过详情页的**构造函数**传过去：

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

<!-- img: detail.png — 联系人详情页 -->

## 4 拿回结果

添加页保存时，`Navigator.pop` 的第二个参数就是带回去的结果。这里带回一个 `MapEntry`：一对“名字 → 电话”：

```dart
  void _save() {
    if (!_formKey.currentState!.validate()) return;
    final name = _nameController.text.trim();
    final phone = _phoneController.text.trim();
    Navigator.pop(context, MapEntry(name, phone));
  }
```

首页在 push 前面加 `await`（异步等待），等新页面关掉，再拿到结果往下走：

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

`async`/`await` 第 23 课细讲，这里先记住：`await` 会等那一页关掉。

## 5 易错点

用户在添加页直接点返回，什么都没保存——这时拿回的结果是 `null`。所以上面那行 `if (entry == null) return;` 不能少，否则会把空数据加进列表，甚至崩溃。

## 小结

- push 打开新页面，pop 回到上一页
- 数据通过构造函数传过去
- pop 带结果回来，push 前加 await 接住，记得判断 null

## 本课术语

| 中文 | English |
|---|---|
| 页面栈 | navigation stack |
| 导航 | Navigator |
| 路由 | route |
| 传参 | passing data |
| 异步等待 | await |

## 让 AI 来做

> 把添加联系人的表单挪到单独页面，保存时用 Navigator.pop 带回名字和电话，首页用 await 接住，没结果就忽略。

## 课后练习

1. 在详情页加一个删除按钮，删除后返回列表（提示：pop 回一个表示“已删除”的结果）。
