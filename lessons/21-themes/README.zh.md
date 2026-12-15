# 21 主题与配色

English: [README.md](README.md)

<!-- video -->
**视频**：[Bilibili](https://www.bilibili.com/video/BV1LoUAzrEXM) · [YouTube](https://youtu.be/sVwas_rBi38)
<!-- /video -->

**代码**：起点 [start](start) ｜ 完成 [final](final)

## 本课目标

- 知道 Material 3 的配色方案从一个种子色生成
- 会用 `Theme.of(context)` 在代码里取主题颜色
- 会把按钮、列表等组件的样式集中写进 `ThemeData`

## 1 Material 3 配色

Flutter 默认的设计规范是 Material 3。它的配色方案（color scheme）可以从一个种子色（seed color）自动生成：主色、次色、背景色、错误色，以及每种颜色上面该用的文字颜色，都搭配好了。

```dart
ColorScheme.fromSeed(
  seedColor: Color(0xFF2A9D8F),
)
```

## 2 一个种子色

把主题单独放进一个文件 `lib/theme.dart`。HabitDaily 的品牌色定为 `0xFF2A9D8F`，其他颜色都由它生成：

```dart
/// HabitDaily's brand color: every other color is derived from it.
const seedColor = Color(0xFF2A9D8F);

ThemeData buildTheme() {
  final colorScheme = ColorScheme.fromSeed(seedColor: seedColor);
  return ThemeData(
    colorScheme: colorScheme,
    // ...
```

`main.dart` 里不再直接写 `ThemeData`，改成调用它：

```dart
theme: buildTheme(),
```

换一个种子色保存，整个 App 的颜色一起变：一处改，全部变。

<!-- img: seed-colors.png — 换种子色后整个界面的颜色一起变 -->

## 3 在代码里取主题

起点代码里有几处写死的颜色：删除背景 `Colors.red`、打卡对勾 `Colors.green`、空状态的 `Colors.grey`。换主题时它们不会跟着变，所以都改成从主题取：

```dart
color: done ? Theme.of(context).colorScheme.primary : null,
```

```dart
background: Container(
  color: Theme.of(context).colorScheme.error,
  alignment: Alignment.centerRight,
  padding: const EdgeInsets.symmetric(horizontal: 24),
  child: Icon(
    Icons.delete,
    color: Theme.of(context).colorScheme.onError,
  ),
),
```

一个 Widget 里要用好几次，就先存成局部变量：

```dart
final colors = Theme.of(context).colorScheme;
```

```dart
Icon(Icons.eco, size: 64, color: colors.outline),
```

注意：颜色从主题取以后，这些 Widget 前面就不能再加 `const` 了，因为颜色要到运行时才知道。

**易错点**：到处写 `Colors.blue` 这样的固定颜色，换主题时总有漏改的地方。界面上的颜色尽量都从 `colorScheme` 里取。

## 4 组件主题

按钮、列表、标签这些组件的样式，也可以在 `ThemeData` 里统一设置，不用每个地方单独写：

```dart
return ThemeData(
  colorScheme: colorScheme,
  appBarTheme: AppBarTheme(backgroundColor: colorScheme.surface),
  listTileTheme: ListTileThemeData(iconColor: colorScheme.primary),
  chipTheme: ChipThemeData(selectedColor: colorScheme.primaryContainer),
  floatingActionButtonTheme: FloatingActionButtonThemeData(
    backgroundColor: colorScheme.primary,
    foregroundColor: colorScheme.onPrimary,
  ),
);
```

保存后，AppBar、列表图标、加号按钮、添加页的图标选择都换上了统一的颜色。

<!-- img: themed-home.png — 应用了组件主题的首页 -->

## 小结

- Material 3 的整套配色由一个种子色生成：`ColorScheme.fromSeed`
- 代码里用 `Theme.of(context).colorScheme` 取颜色，不要写死
- 组件样式集中写在 `ThemeData` 的各个 `xxxTheme` 里

## 本课术语

| 中文 | English |
|---|---|
| 主题 | theme |
| 配色方案 | color scheme |
| 种子色 | seed color |
| Material 3 | Material 3 |

## 让 AI 来做

> 新建 theme.dart，用 ColorScheme.fromSeed 生成配色，把代码里写死的 Colors 换成 Theme.of(context).colorScheme 里的颜色。

## 课后练习

1. 给每个习惯图标换成配色方案里不同的颜色（primary、secondary、tertiary 轮流用）。
