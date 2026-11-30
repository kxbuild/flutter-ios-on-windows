# 08 Dart basics: classes and null safety

中文：[README.zh.md](README.zh.md)

<!-- video -->
**Video**: [Bilibili](https://www.bilibili.com/video/BV1md1QzREAo) · [YouTube](https://youtu.be/J-RLM1UZqJI)
<!-- /video -->

**Code**: [start](start) | [final](final)

## Goals

- Define a class: fields, a constructor, the `this.` shorthand, a named constructor
- Understand nullable types: a question mark after the type means "may have no value"
- Read `?.`, `??`, `!`, and `late`, and know that a wrong `!` crashes
- Feed the UI from an object

## 1 Classes and constructors

A class is a template for data: **fields** hold the object's data, and the **constructor** passes data in when an object is created. `this.name` means "store the parameter straight in the field with the same name".

Create `lib/profile.dart`:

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

`Profile.sample()` is a **named constructor**: a class can have several ways to be created, and this one gives sample data.

## 2 Nullable types

By default, no Dart type can be null. Add a question mark after the type to allow it:

```dart
  final String name;
  final String bio;
  final String? nickname;
```

A nickname is optional, so it's a `String?`. Calling a method on a nullable value directly is a compile error: the compiler makes you handle the "no value" case first. That's **null safety**.

## 3 Null-safe operators

Try them one by one in `bin/classes.dart`, run in the terminal:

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

- `?.`: if the value is null, skip it; the result is null too;
- `??`: if the value is null, use the fallback after it;
- `!`: tells the compiler "I promise it's not null". Break the promise and it crashes at run time with `Null check operator used on a null value`.

And `late`: declare now, assign before first use.

```dart
  // late: assigned before first use, not at declaration
  late String greeting;
  greeting = 'Hello, ${ada.handle}';
  print(greeting);
```

`handle` uses `??` as a fallback for the nickname:

```dart
  String get handle => '@${nickname ?? name.toLowerCase()}';
```

<!-- img: classes-terminal.png — the terminal output and the crash message -->

## 4 Using it in the UI

Replace the hard-coded data in the profile header with a `Profile` object. `ProfileHeader` gets a `profile` parameter:

```dart
  const ProfileHeader({super.key, required this.profile});

  final Profile profile;
```

The UI reads its fields:

```dart
              Stat(label: 'Posts', value: '${profile.posts}'),
              Stat(label: 'Followers', value: '${profile.followers}'),
              Stat(label: 'Following', value: '${profile.following}'),
```

And `main` passes in the sample data:

```dart
        body: SafeArea(child: ProfileHeader(profile: Profile.sample())),
```

<!-- img: profile.png — the profile header fed by a Profile -->

## Summary

- A class is a template for data; the constructor creates objects
- Only types with a question mark can be null, and the compiler makes you handle it
- `?.` skips, `??` falls back, `!` promises non-null (and crashes if wrong)

## Key terms

| English | 中文 |
|---|---|
| class | 类 |
| object | 对象 |
| constructor | 构造函数 |
| null safety | 空安全 |
| nullable | 可空 |

## Ask AI

> Write a Dart class Profile: name and bio are required, nickname is nullable, and add a getter that falls back to the lowercase name when there's no nickname.

## Exercises

1. Add a named constructor `Profile.guest()` to `Profile`, named Guest, with defaults for the rest.
