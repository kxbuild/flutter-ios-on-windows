# 22 Using pub packages

中文：[README.zh.md](README.zh.md)

<!-- video -->
**Video**: [Bilibili](https://www.bilibili.com/video/BV1xTmUzUEv8) · [YouTube](https://youtu.be/cjmtZvYD8sc)
<!-- /video -->

**Code**: [start](start) | [final](final)

## Goals

- Pick a trustworthy package on pub.dev
- Install with `flutter pub add`, and read pubspec.yaml and pubspec.lock
- Understand the `^` in a version, and know that plugins need a fresh Build & Run

## 1 Choosing a package on pub.dev

Code that others wrote for you to reuse is a package. Dart and Flutter packages live on [pub.dev](https://pub.dev). The provider we installed in lesson 19 is one.

When choosing one, check:

- Likes and downloads: how many people use it
- Pub Points: the quality score
- Publisher and last update: is it maintained
- Whether iOS is among the supported platforms

In this lesson we use the intl package to show today's date on the home page.

<!-- img: pubdev-intl.png — the intl package page on pub.dev -->

## 2 Installing

Run this in the VS Code terminal:

```powershell
flutter pub add intl
```

It adds the dependency to `pubspec.yaml` and downloads it:

```yaml
  cupertino_icons: ^1.0.8
  provider: ^6.1.5+1
  intl: ^0.20.3
```

Then import and use it in `lib/widgets/today_header.dart`. `DateFormat` turns a date into text by a pattern; `MMM d, EEEE` gives "Nov 19, Thursday":

```dart
import 'package:intl/intl.dart';
```

```dart
Text(
  DateFormat('MMM d, EEEE').format(DateTime.now()),
  style: Theme.of(context).textTheme.labelLarge,
),
Text('Today', style: Theme.of(context).textTheme.headlineSmall),
```

intl is pure Dart, so after saving, hot reload shows the new date line on the home page.

<!-- img: date-header.png — the date above "Today" on the home page -->

## 3 Version numbers

What does `^0.20.3` mean? A version has three parts: major.minor.patch. The `^` allows automatic upgrades to newer compatible versions.

So could every computer install something different? No. `pubspec.lock` records the exact version installed, so everyone on the team gets the same one:

```yaml
  intl:
    dependency: "direct main"
    description:
      name: intl
      sha256: "1ca20c894b1717686a2319b8548763d812bc0aabdac580420a44c5178c57a867"
      url: "https://pub.dev"
    source: hosted
    version: "0.20.3"
```

That's why `pubspec.lock` is committed along with the code.

## 4 Plugins need a rebuild

intl is pure Dart. Some packages also contain native iOS code; those are plugins, like shared_preferences in lesson 24.

After adding a plugin, stop the app and Build & Run again so the native code is compiled in. KXBuild installs the iOS-side dependencies for you. With only a hot reload you'd get a `MissingPluginException`.

## Summary

- Choose packages on pub.dev by likes, quality score and maintenance
- Install with `flutter pub add`; `pubspec.lock` pins the versions
- After adding a plugin, Build & Run again

## Key terms

| 中文 | English |
|---|---|
| 包 | package |
| 插件包 | plugin |
| 依赖 | dependency |
| 版本号 | version |

## Ask AI

> Use the intl package to show today's date above the home page title, formatted as MMM d, EEEE.

## Exercises

1. Use intl's `Intl.plural` to show the streak as "1 day" / "3 days".
