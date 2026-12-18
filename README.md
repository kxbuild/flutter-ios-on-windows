# Flutter: Beginner to Expert — build iOS apps with Flutter on Windows

**Build iOS apps with Flutter on a Windows PC: from zero to an app running on your iPhone and submitted to the App Store.** A free video course in English and Chinese; this repo holds all of its code and written lessons.

- **Who it's for**: complete beginners. No Dart needed; any programming experience helps.
- **What you build**: over –8 lessons, HabitDaily, a habit tracker (habits, daily check-ins, streaks, a calendar, local storage, a quote of the day, reminders, English and Chinese), signed and submitted to the App Store. In the last lesson, an AI coding agent builds a complete expense-tracker app in one hour.
- **How it works**: one lesson a day, ––12 minutes each, one topic per lesson. Every lesson has starting code and finished code: code along with the video, then compare.
- **Versions**: Flutter –.47.8 · Dart –.1–.7 · iOS 17 or later · VS Code + the KXBuild extension

中文：[README.zh.md](README.zh.md)

<!-- links -->
**Videos**: [YouTube playlist](https://www.youtube.com/playlist?list=PLPjfLxuxybDs)
<!-- /links -->

## FAQ

**Can I build iOS apps on Windows?**
Yes. The whole course is recorded on Windows: write Flutter code in VS Code, build and sign with the KXBuild extension, install on an iPhone over USB, run and debug it with hot reload, and produce an .ipa ready for the App Store. The same workflow also works on Linux and macOS.

**What do I need?**
A computer (Windows, Linux or macOS), an iPhone with iOS 17 or later and a cable, and an Apple ID. A free Apple ID is enough to run on your own iPhone; publishing to the App Store needs a paid Apple Developer account.

**I've never programmed. Can I follow along?**
Yes. Lesson 00 covers why learning to code still matters with AI; lesson 01 gets your first app running on an iPhone. Dart is taught as it comes up, with four short Dart lessons along the way.

**Can I use the code?**
Yes. All code and text are in the public domain (The Unlicense): copy, change and use them for anything, no attribution needed.

**Where do I ask questions?**
In this repo's [Discussions](https://github.com/kxbuild/flutter-ios-on-windows/discussions) (share your progress with `#FlutterDaily` too). Found a bug in the code? Open an [Issue](https://github.com/kxbuild/flutter-ios-on-windows/issues).

## How to use

One folder per lesson (`lessons/`):

- `README.md`: the written lesson and links to the video
- `start/`: the code at the start of the lesson; follow along with the video
- `final/`: the finished code; compare when you're done

To open a lesson's `start/` or `final/`: open the folder in VS Code, connect your iPhone, and click Build & Run in the KXBuild view. The first time, run Doctor once.


## Lessons

<!-- lessons -->
### Basics

| # | Lesson | Video | Code |
|---|---|---|---|
| 00 | [AI can write code now. Should you still learn to code?](lessons/00-why-code/README.md) | [Bilibili](https://www.bilibili.com/video/BV1AqyJzRESi) · [YouTube](https://youtu.be/ktOP4-7I0_k) | [start](lessons/00-why-code/start) · [final](lessons/00-why-code/final) |
| 01 | [Your first Flutter app on iPhone](lessons/01-first-app/README.md) | [Bilibili](https://www.bilibili.com/video/BV1T8yJz8EA4) · [YouTube](https://youtu.be/X6LbHDJSKak) | [start](lessons/01-first-app/start) · [final](lessons/01-first-app/final) |
| 02 | [Project structure and main.dart](lessons/02-project-structure/README.md) | [Bilibili](https://www.bilibili.com/video/BV1z3ydzEEn8) · [YouTube](https://youtu.be/UROCJV82VOI) | [start](lessons/02-project-structure/start) · [final](lessons/02-project-structure/final) |
| 03 | [Dart basics: variables and functions](lessons/03-dart-basics/README.md) | [Bilibili](https://www.bilibili.com/video/BV1pgyqzTEqz) · [YouTube](https://youtu.be/YQgRRX8JGNA) | [start](lessons/03-dart-basics/start) · [final](lessons/03-dart-basics/final) |
| 04 | [What is a widget](lessons/04-widgets/README.md) | [Bilibili](https://www.bilibili.com/video/BV1WxyizTEa4) · [YouTube](https://youtu.be/V2oxzQlI_Fs) | [start](lessons/04-widgets/start) · [final](lessons/04-widgets/final) |
| 05 | [Text, icons and images](lessons/05-text-images/README.md) | [Bilibili](https://www.bilibili.com/video/BV1FUyyzsEy8) · [YouTube](https://youtu.be/9xMlikfpmbw) | [start](lessons/05-text-images/start) · [final](lessons/05-text-images/final) |
| 06 | [Layout: Row and Column](lessons/06-row-column/README.md) | [Bilibili](https://www.bilibili.com/video/BV1t11szmE48) · [YouTube](https://youtu.be/QoDsIMYTbt4) | [start](lessons/06-row-column/start) · [final](lessons/06-row-column/final) |
| 07 | [Layout: Stack and constraints](lessons/07-stack-constraints/README.md) | [Bilibili](https://www.bilibili.com/video/BV1J11AzuEnT) · [YouTube](https://youtu.be/E4he8rLHEZE) | [start](lessons/07-stack-constraints/start) · [final](lessons/07-stack-constraints/final) |
| 08 | [Dart basics: classes and null safety](lessons/08-dart-classes/README.md) | [Bilibili](https://www.bilibili.com/video/BV1md1QzREAo) · [YouTube](https://youtu.be/J-RLM1UZqJI) | [start](lessons/08-dart-classes/start) · [final](lessons/08-dart-classes/final) |
| 09 | [StatefulWidget and setState](lessons/09-set-state/README.md) | [Bilibili](https://www.bilibili.com/video/BV1RA1hz6EKz) · [YouTube](https://youtu.be/7ZAx-g6iVdk) | [start](lessons/09-set-state/start) · [final](lessons/09-set-state/final) |
| 10 | [Mini project: a profile card](lessons/10-profile-card/README.md) | [Bilibili](https://www.bilibili.com/video/BV1GH1zzhERR) · [YouTube](https://youtu.be/TLeNECpw0YA) | [start](lessons/10-profile-card/start) · [final](lessons/10-profile-card/final) |

### Core

| # | Lesson | Video | Code |
|---|---|---|---|
| 11 | [Buttons and gestures](lessons/11-gestures/README.md) | [Bilibili](https://www.bilibili.com/video/BV1rjkBzPESC) · [YouTube](https://youtu.be/fnqhD1p86dc) | [start](lessons/11-gestures/start) · [final](lessons/11-gestures/final) |
| 12 | [Lists with ListView](lessons/12-listview/README.md) | [Bilibili](https://www.bilibili.com/video/BV1HMkpzsEY5) · [YouTube](https://youtu.be/VYf5jxurZVo) | [start](lessons/12-listview/start) · [final](lessons/12-listview/final) |
| 13 | [Dart basics: collections](lessons/13-dart-collections/README.md) | [Bilibili](https://www.bilibili.com/video/BV1RGkDzsEDH) · [YouTube](https://youtu.be/Fpv3AKAAcp8) | [start](lessons/13-dart-collections/start) · [final](lessons/13-dart-collections/final) |
| 14 | [Text fields and forms](lessons/14-forms/README.md) | [Bilibili](https://www.bilibili.com/video/BV18dkZzuE9u) · [YouTube](https://youtu.be/KCi1XWMeCPQ) | [start](lessons/14-forms/start) · [final](lessons/14-forms/final) |
| 15 | [Navigation and passing data](lessons/15-navigation/README.md) | [Bilibili](https://www.bilibili.com/video/BV14DCvzMEiG) · [YouTube](https://youtu.be/qGTKORzfBeY) | [start](lessons/15-navigation/start) · [final](lessons/15-navigation/final) |
| 16 | [HabitDaily: the home screen](lessons/16-habit-home/README.md) | [Bilibili](https://www.bilibili.com/video/BV1WyC7zEEQ2) · [YouTube](https://youtu.be/RE_Ke6wQI4A) | [start](lessons/16-habit-home/start) · [final](lessons/16-habit-home/final) |
| 17 | [Adding a habit](lessons/17-add-habit/README.md) | [Bilibili](https://www.bilibili.com/video/BV1wPC4zqELc) · [YouTube](https://youtu.be/KwnfcGzVN-c) | [start](lessons/17-add-habit/start) · [final](lessons/17-add-habit/final) |
| 18 | [Check-ins and lifting state up](lessons/18-check-ins/README.md) | [Bilibili](https://www.bilibili.com/video/BV1p4ywzBEqb) · [YouTube](https://youtu.be/OpwaZYJ763U) | [start](lessons/18-check-ins/start) · [final](lessons/18-check-ins/final) |
| 19 | [State management with Provider](lessons/19-provider/README.md) | [Bilibili](https://www.bilibili.com/video/BV1UNC2zqEEL) · [YouTube](https://youtu.be/fLA3E6iPY2A) | [start](lessons/19-provider/start) · [final](lessons/19-provider/final) |
| 20 | [Review and challenge: Core (review)](lessons/20-review-core/README.md) | [Bilibili](https://www.bilibili.com/video/BV1g7CRzaEzv) · [YouTube](https://youtu.be/lAF7vhcz63Q) | [start](lessons/20-review-core/start) · [final](lessons/20-review-core/final) |

### Advanced

| # | Lesson | Video | Code |
|---|---|---|---|
| 21 | [Themes and Material 3](lessons/21-themes/README.md) | [Bilibili](https://www.bilibili.com/video/BV1LoUAzrEXM) · [YouTube](https://youtu.be/sVwas_rBi38) | [start](lessons/21-themes/start) · [final](lessons/21-themes/final) |
| 22 | [Using pub packages](lessons/22-pub-packages/README.md) | [Bilibili](https://www.bilibili.com/video/BV1xTmUzUEv8) · [YouTube](https://youtu.be/cjmtZvYD8sc) | [start](lessons/22-pub-packages/start) · [final](lessons/22-pub-packages/final) |
| 23 | [Dart basics: async programming](lessons/23-dart-async/README.md) | [Bilibili](https://www.bilibili.com/video/BV1sEmXzoEzN) · [YouTube](https://youtu.be/2ay7eVG6QII) | [start](lessons/23-dart-async/start) · [final](lessons/23-dart-async/final) |
| 24 | [Saving habits locally](lessons/24-local-storage/README.md) | [Bilibili](https://www.bilibili.com/video/BV1d4Uaz9Eag) · [YouTube](https://youtu.be/VXK5y5ahLTQ) | [start](lessons/24-local-storage/start) · [final](lessons/24-local-storage/final) |
<!-- /lessons -->

## License

Everything in this repo, code and text, is in the public domain ([The Unlicense](LICENSE)): copy, change and use it for anything, no attribution needed.
