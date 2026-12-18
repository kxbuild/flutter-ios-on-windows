# Flutter 从入门到精通：在 Windows 上用 Flutter 开发 iOS App

**在 Windows 电脑上，用 Flutter 从零开发 iOS App，装到 iPhone 真机上运行，最后上架 App Store。** 这是一套免费的中英双语视频课程，这个仓库是它的全部代码和图文教程。

- **适合谁**：零基础初学者。不需要学过 Dart，有任何编程基础更好。
- **做出什么**：跟着 38 课一步步做出习惯打卡 App「HabitDaily」（添加习惯、每日打卡、连续天数、打卡日历、本地保存、每日一句、提醒通知、中英双语），打包签名并提交 App Store；最后一课用 AI 编程助手一小时做出一个完整的记账 App。
- **怎么学**：每天一课，每课 3–4 分钟、只讲一件事。每课都有起点代码和完成代码，跟着视频写，写完对照。
- **版本**：Flutter 3.47.8 · Dart 3.13.7 · iOS 17 以上 · VS Code + KXBuild 扩展

English: [README.md](README.md)

<!-- links -->
**视频**：[YouTube 播放列表](https://www.youtube.com/playlist?list=PLPjfLxuxybDs)
<!-- /links -->

## 常见问题

**在 Windows 上能开发 iOS App 吗？**
能。这套课全程在 Windows 上录制：用 VS Code 写 Flutter 代码，用 KXBuild 扩展编译、签名，通过数据线装到 iPhone 上运行和调试，热重载即时生效，最后打出能上传 App Store 的 .ipa。同样的流程在 Linux 和 macOS 上也能用。

**需要什么？**
一台电脑（Windows、Linux 或 macOS）、一部 iOS 17 以上的 iPhone 和数据线、一个 Apple ID。免费的 Apple ID 就能在真机上调试；上架 App Store 需要付费的 Apple 开发者账号。

**我完全没学过编程，能跟上吗？**
能。第 00 课先讲 AI 时代为什么还要学编程，第 01 课就在 iPhone 上跑起第一个应用。Dart 语法用到时再讲，穿插 4 节 Dart 速成课。

**代码可以随便用吗？**
可以。全部代码和文档都在公有领域（The Unlicense），复制、修改、商用都不需要署名。

**有问题去哪儿问？**
在本仓库的 [Discussions](https://github.com/kxbuild/flutter-ios-on-windows/discussions) 里提问或晒成果（话题 `#Flutter打卡`）；代码有错请提 [Issue](https://github.com/kxbuild/flutter-ios-on-windows/issues)。

## 怎么用

每一课一个目录（`lessons/`）：

- `README.zh.md`：这一课的图文教程和视频链接
- `start/`：这一课开始时的代码，跟着视频一起写
- `final/`：这一课结束时的完整代码，写完对照

打开某一课的 `start/` 或 `final/`：在 VS Code 里打开这个文件夹，连上 iPhone，在 KXBuild 侧边栏点 Build & Run。第一次打开先运行一次 Doctor 体检。


## 课程目录

<!-- lessons -->
### 入门

| # | 课程 | 视频 | 代码 |
|---|---|---|---|
| 00 | [AI 都会写代码了，还要学编程吗？](lessons/00-why-code/README.zh.md) | [Bilibili](https://www.bilibili.com/video/BV1AqyJzRESi) · [YouTube](https://youtu.be/ktOP4-7I0_k) | [start](lessons/00-why-code/start) · [final](lessons/00-why-code/final) |
| 01 | [跑起第一个应用](lessons/01-first-app/README.zh.md) | [Bilibili](https://www.bilibili.com/video/BV1T8yJz8EA4) · [YouTube](https://youtu.be/X6LbHDJSKak) | [start](lessons/01-first-app/start) · [final](lessons/01-first-app/final) |
| 02 | [项目结构与入口](lessons/02-project-structure/README.zh.md) | [Bilibili](https://www.bilibili.com/video/BV1z3ydzEEn8) · [YouTube](https://youtu.be/UROCJV82VOI) | [start](lessons/02-project-structure/start) · [final](lessons/02-project-structure/final) |
| 03 | [Dart：变量与函数](lessons/03-dart-basics/README.zh.md) | [Bilibili](https://www.bilibili.com/video/BV1pgyqzTEqz) · [YouTube](https://youtu.be/YQgRRX8JGNA) | [start](lessons/03-dart-basics/start) · [final](lessons/03-dart-basics/final) |
| 04 | [Widget 是什么](lessons/04-widgets/README.zh.md) | [Bilibili](https://www.bilibili.com/video/BV1WxyizTEa4) · [YouTube](https://youtu.be/V2oxzQlI_Fs) | [start](lessons/04-widgets/start) · [final](lessons/04-widgets/final) |
| 05 | [文字、图标与图片](lessons/05-text-images/README.zh.md) | [Bilibili](https://www.bilibili.com/video/BV1FUyyzsEy8) · [YouTube](https://youtu.be/9xMlikfpmbw) | [start](lessons/05-text-images/start) · [final](lessons/05-text-images/final) |
| 06 | [布局：行与列](lessons/06-row-column/README.zh.md) | [Bilibili](https://www.bilibili.com/video/BV1t11szmE48) · [YouTube](https://youtu.be/QoDsIMYTbt4) | [start](lessons/06-row-column/start) · [final](lessons/06-row-column/final) |
| 07 | [布局：Stack 与约束](lessons/07-stack-constraints/README.zh.md) | [Bilibili](https://www.bilibili.com/video/BV1J11AzuEnT) · [YouTube](https://youtu.be/E4he8rLHEZE) | [start](lessons/07-stack-constraints/start) · [final](lessons/07-stack-constraints/final) |
| 08 | [Dart：类与空安全](lessons/08-dart-classes/README.zh.md) | [Bilibili](https://www.bilibili.com/video/BV1md1QzREAo) · [YouTube](https://youtu.be/J-RLM1UZqJI) | [start](lessons/08-dart-classes/start) · [final](lessons/08-dart-classes/final) |
| 09 | [setState 与状态](lessons/09-set-state/README.zh.md) | [Bilibili](https://www.bilibili.com/video/BV1RA1hz6EKz) · [YouTube](https://youtu.be/7ZAx-g6iVdk) | [start](lessons/09-set-state/start) · [final](lessons/09-set-state/final) |
| 10 | [小练习：个人名片](lessons/10-profile-card/README.zh.md) | [Bilibili](https://www.bilibili.com/video/BV1GH1zzhERR) · [YouTube](https://youtu.be/TLeNECpw0YA) | [start](lessons/10-profile-card/start) · [final](lessons/10-profile-card/final) |

### 核心

| # | 课程 | 视频 | 代码 |
|---|---|---|---|
| 11 | [按钮与手势](lessons/11-gestures/README.zh.md) | [Bilibili](https://www.bilibili.com/video/BV1rjkBzPESC) · [YouTube](https://youtu.be/fnqhD1p86dc) | [start](lessons/11-gestures/start) · [final](lessons/11-gestures/final) |
| 12 | [ListView 列表](lessons/12-listview/README.zh.md) | [Bilibili](https://www.bilibili.com/video/BV1HMkpzsEY5) · [YouTube](https://youtu.be/VYf5jxurZVo) | [start](lessons/12-listview/start) · [final](lessons/12-listview/final) |
| 13 | [Dart：集合](lessons/13-dart-collections/README.zh.md) | [Bilibili](https://www.bilibili.com/video/BV1RGkDzsEDH) · [YouTube](https://youtu.be/Fpv3AKAAcp8) | [start](lessons/13-dart-collections/start) · [final](lessons/13-dart-collections/final) |
| 14 | [输入框与表单](lessons/14-forms/README.zh.md) | [Bilibili](https://www.bilibili.com/video/BV18dkZzuE9u) · [YouTube](https://youtu.be/KCi1XWMeCPQ) | [start](lessons/14-forms/start) · [final](lessons/14-forms/final) |
| 15 | [页面跳转与传值](lessons/15-navigation/README.zh.md) | [Bilibili](https://www.bilibili.com/video/BV14DCvzMEiG) · [YouTube](https://youtu.be/qGTKORzfBeY) | [start](lessons/15-navigation/start) · [final](lessons/15-navigation/final) |
| 16 | [主线开工：习惯首页](lessons/16-habit-home/README.zh.md) | [Bilibili](https://www.bilibili.com/video/BV1WyC7zEEQ2) · [YouTube](https://youtu.be/RE_Ke6wQI4A) | [start](lessons/16-habit-home/start) · [final](lessons/16-habit-home/final) |
| 17 | [添加习惯页面](lessons/17-add-habit/README.zh.md) | [Bilibili](https://www.bilibili.com/video/BV1wPC4zqELc) · [YouTube](https://youtu.be/KwnfcGzVN-c) | [start](lessons/17-add-habit/start) · [final](lessons/17-add-habit/final) |
| 18 | [打卡与状态提升](lessons/18-check-ins/README.zh.md) | [Bilibili](https://www.bilibili.com/video/BV1p4ywzBEqb) · [YouTube](https://youtu.be/OpwaZYJ763U) | [start](lessons/18-check-ins/start) · [final](lessons/18-check-ins/final) |
| 19 | [Provider 入门](lessons/19-provider/README.zh.md) | [Bilibili](https://www.bilibili.com/video/BV1UNC2zqEEL) · [YouTube](https://youtu.be/fLA3E6iPY2A) | [start](lessons/19-provider/start) · [final](lessons/19-provider/final) |
| 20 | [复习与挑战：核心篇（复习）](lessons/20-review-core/README.zh.md) | [Bilibili](https://www.bilibili.com/video/BV1g7CRzaEzv) · [YouTube](https://youtu.be/lAF7vhcz63Q) | [start](lessons/20-review-core/start) · [final](lessons/20-review-core/final) |

### 进阶

| # | 课程 | 视频 | 代码 |
|---|---|---|---|
| 21 | [主题与配色](lessons/21-themes/README.zh.md) | [Bilibili](https://www.bilibili.com/video/BV1LoUAzrEXM) · [YouTube](https://youtu.be/sVwas_rBi38) | [start](lessons/21-themes/start) · [final](lessons/21-themes/final) |
| 22 | [使用 pub 包](lessons/22-pub-packages/README.zh.md) | [Bilibili](https://www.bilibili.com/video/BV1xTmUzUEv8) · [YouTube](https://youtu.be/cjmtZvYD8sc) | [start](lessons/22-pub-packages/start) · [final](lessons/22-pub-packages/final) |
| 23 | [Dart：异步编程](lessons/23-dart-async/README.zh.md) | [Bilibili](https://www.bilibili.com/video/BV1sEmXzoEzN) · [YouTube](https://youtu.be/2ay7eVG6QII) | [start](lessons/23-dart-async/start) · [final](lessons/23-dart-async/final) |
| 24 | [本地保存数据](lessons/24-local-storage/README.zh.md) | [Bilibili](https://www.bilibili.com/video/BV1d4Uaz9Eag) · [YouTube](https://youtu.be/VXK5y5ahLTQ) | [start](lessons/24-local-storage/start) · [final](lessons/24-local-storage/final) |
<!-- /lessons -->

## 许可

本仓库的代码和文档都放弃版权、进入公有领域（[The Unlicense](LICENSE)）：可以随意复制、修改、商用，不需要署名。
