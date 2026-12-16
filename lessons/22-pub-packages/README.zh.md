# 22 使用 pub 包

English: [README.md](README.md)

<!-- video -->
**视频**：[Bilibili](https://www.bilibili.com/video/BV1xTmUzUEv8) · [YouTube](https://youtu.be/cjmtZvYD8sc)
<!-- /video -->

**代码**：起点 [start](start) ｜ 完成 [final](final)

## 本课目标

- 会在 pub.dev 上挑选一个靠谱的包
- 会用 `flutter pub add` 安装，看懂 pubspec.yaml 和 pubspec.lock
- 看懂版本号里的 `^`，知道插件包装完要重新 Build & Run

## 1 在 pub.dev 选包

别人写好、可以直接拿来用的代码叫包（package）。Dart 和 Flutter 的包都在 [pub.dev](https://pub.dev) 上。第 19 课装过的 provider 就是一个包。

挑包时看这几样：

- 点赞数和下载量：用的人多不多
- Pub Points：质量分
- 发布者和更新时间：有没有人在维护
- 支持的平台里有没有 iOS

这一课要用 intl 包，在首页显示今天的日期。

<!-- img: pubdev-intl.png — pub.dev 上 intl 包的页面 -->

## 2 安装

在 VS Code 的终端里运行：

```powershell
flutter pub add intl
```

它会自动把依赖（dependency）写进 `pubspec.yaml`，并下载下来：

```yaml
  cupertino_icons: ^1.0.8
  provider: ^6.1.5+1
  intl: ^0.20.3
```

然后在 `lib/widgets/today_header.dart` 里导入并使用。`DateFormat` 按格式把日期变成文字，`MMM d, EEEE` 的效果是 “Nov 19, Thursday”：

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

intl 是纯 Dart 包，保存后热重载就能看到首页多了一行日期。

<!-- img: date-header.png — 首页“Today”上方的日期 -->

## 3 版本号

`^0.20.3` 是什么意思？版本号（version）的三段是“主版本.次版本.修订号”。`^` 表示可以自动升级到兼容的新版本。

那每台电脑装的会不会不一样？不会。`pubspec.lock` 记下了实际安装的版本，团队里每个人用的都一样：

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

所以 `pubspec.lock` 要和代码一起提交。

## 4 插件包与重新编译

intl 是纯 Dart 代码。有些包里还带着 iOS 原生代码，叫插件包（plugin），比如第 24 课要用的 shared_preferences。

装了插件包以后，要停止运行，重新 Build & Run，原生代码才会编译进 App。KXBuild 会自动处理 iOS 那边的依赖安装。如果只热重载，会报 `MissingPluginException`。

## 小结

- 在 pub.dev 挑包，看点赞、质量分和维护情况
- `flutter pub add` 安装，`pubspec.lock` 锁定版本
- 插件包装完要重新 Build & Run

## 本课术语

| 中文 | English |
|---|---|
| 包 | package |
| 插件包 | plugin |
| 依赖 | dependency |
| 版本号 | version |

## 让 AI 来做

> 用 intl 包在首页标题上面显示今天的日期，格式是 MMM d, EEEE。

## 课后练习

1. 用 intl 的 `Intl.plural`，把连续天数显示成 “1 day” / “3 days”。
