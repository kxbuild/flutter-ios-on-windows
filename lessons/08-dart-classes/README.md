# 08 Dart：类与空安全

English: [README.en.md](README.en.md)

<!-- video -->
**视频**：[Bilibili](https://www.bilibili.com/video/BV1md1QzREAo) · [YouTube](https://youtu.be/J-RLM1UZqJI)
<!-- /video -->

**代码**：起点 [start](start) ｜ 完成 [final](final)

## 本课目标

- 会定义一个类（class）：字段、构造函数（constructor）、`this.` 简写、命名构造函数
- 理解可空（nullable）类型：类型后面加问号，表示“可能没有值”
- 读懂 `?.`、`??`、`!` 和 `late`，知道 `!` 用错了会崩溃
- 用一个对象（object）给界面提供数据

## 1 类和构造函数

类是数据的模具：**字段**是对象里存的数据，**构造函数**负责在创建对象时传入数据。`this.name` 的意思是“参数直接存进同名字段”。

新建 `lib/profile.dart`：

```dart
class Profile {
  Profile({
    required this.name,
    required this.bio,
    this.nickname,
    this.posts = 0,
    this.followers = 0,
    this.following = 0,
  });

  Profile.sample()
    : name = 'Ada Lovelace',
      bio = 'Flutter learner, building my first apps on iPhone',
      nickname = 'ada',
      posts = 12,
      followers = 340,
      following = 87;
```

`Profile.sample()` 是一个**命名构造函数**：同一个类可以有多种创建方式，这个直接给出一份示例数据。

## 2 可空类型

Dart 默认任何类型都不能是空（null）。类型后面加问号，才允许为空：

```dart
  final String name;
  final String bio;
  final String? nickname;
```

昵称可以没有，所以是 `String?`。对可空的值直接调用方法，编译器会报错——它逼你先处理“没有值”的情况。这就是**空安全**（null safety）。

## 3 空安全运算符

在 `bin/classes.dart` 里逐个试，用终端运行：

```powershell
dart run bin/classes.dart
```

```dart
  // Nullable values
  String? nickname = bob.nickname;
  print(nickname); // null
  print(nickname?.length); // null, no crash
  print(nickname ?? 'no nickname'); // fallback value
  print(ada.nickname!.toUpperCase()); // "I promise it's not null"
  print(bob.handle);
```

- `?.`：值是空就跳过，结果也是空；
- `??`：值是空就用后面的默认值；
- `!`：告诉编译器“我保证它不为空”。保证错了，运行时就会崩溃，报 `Null check operator used on a null value`。

还有 `late`：先声明，在第一次使用之前再赋值。

```dart
  // late: assigned before first use, not at declaration
  late String greeting;
  greeting = 'Hello, ${ada.handle}';
  print(greeting);
```

`handle` 用 `??` 给昵称兜底：

```dart
  String get handle => '@${nickname ?? name.toLowerCase()}';
```

<!-- img: classes-terminal.png — 终端里的运行结果和崩溃报错 -->

## 4 用在界面里

把资料卡里写死的数据换成从 `Profile` 对象读。`ProfileHeader` 多了一个 `profile` 参数：

```dart
  const ProfileHeader({super.key, required this.profile});

  final Profile profile;
```

界面里用它的字段：

```dart
              Stat(label: 'Posts', value: '${profile.posts}'),
              Stat(label: 'Followers', value: '${profile.followers}'),
              Stat(label: 'Following', value: '${profile.following}'),
```

在 `main` 里传入示例数据：

```dart
        body: SafeArea(child: ProfileHeader(profile: Profile.sample())),
```

<!-- img: profile.png — 从 Profile 读数据的资料卡 -->

## 小结

- 类是数据的模具，构造函数负责创建对象
- 类型加问号才能为空，编译器逼你先处理
- `?.` 跳过、`??` 默认值、`!` 保证不为空（用错会崩溃）

## 本课术语

| 中文 | English |
|---|---|
| 类 | class |
| 对象 | object |
| 构造函数 | constructor |
| 空安全 | null safety |
| 可空 | nullable |

## 让 AI 来做

> 写一个 Dart 类 Profile：name 和 bio 必填，nickname 可空，再加一个 getter，昵称为空时用名字的小写。

## 课后练习

1. 给 `Profile` 加一个命名构造 `Profile.guest()`，名字叫 Guest，其余用默认值。
