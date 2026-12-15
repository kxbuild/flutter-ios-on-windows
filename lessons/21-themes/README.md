# 21 Themes and Material 3

中文：[README.zh.md](README.zh.md)

<!-- video -->
**Video**: [Bilibili](https://www.bilibili.com/video/BV1LoUAzrEXM) · [YouTube](https://youtu.be/sVwas_rBi38)
<!-- /video -->

**Code**: [start](start) | [final](final)

## Goals

- Know that a Material 3 color scheme is generated from one seed color
- Read theme colors in code with `Theme.of(context)`
- Put the styles of buttons, lists and other components in `ThemeData`

## 1 Material 3 colors

Flutter's default design system is Material 3. Its color scheme can be generated from a single seed color: primary, secondary, background, error, and the right text color on top of each, all matched.

```dart
ColorScheme.fromSeed(
  seedColor: Color(0xFF2A9D8F),
)
```

## 2 One seed color

Put the theme in its own file, `lib/theme.dart`. HabitDaily's brand color is `0xFF2A9D8F`; every other color comes from it:

```dart
/// HabitDaily's brand color: every other color is derived from it.
const seedColor = Color(0xFF2A9D8F);

ThemeData buildTheme() {
  final colorScheme = ColorScheme.fromSeed(seedColor: seedColor);
  return ThemeData(
    colorScheme: colorScheme,
    // ...
```

`main.dart` no longer builds a `ThemeData` itself; it calls this function:

```dart
theme: buildTheme(),
```

Change the seed and save, and every color in the app changes with it: one change, all colors.

<!-- img: seed-colors.png — the whole UI changes color with the seed -->

## 3 Reading the theme in code

The starting code has a few hard-coded colors: `Colors.red` behind delete, `Colors.green` on the check mark, `Colors.grey` in the empty state. They don't follow the theme, so we read them from it instead:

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

When a widget uses it several times, keep it in a local variable:

```dart
final colors = Theme.of(context).colorScheme;
```

```dart
Icon(Icons.eco, size: 64, color: colors.outline),
```

Note: once a color comes from the theme, that widget can't be `const` any more, because the color is only known at run time.

**Common mistake**: writing fixed colors like `Colors.blue` everywhere means something always gets missed when the theme changes. Take UI colors from `colorScheme` wherever you can.

## 4 Component themes

The styles of buttons, lists, chips and other components can also be set once in `ThemeData` instead of at every use:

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

Save, and the AppBar, list icons, plus button and the icon chips on the add page all share the same colors.

<!-- img: themed-home.png — the home page with component themes -->

## Summary

- A whole Material 3 color scheme comes from one seed: `ColorScheme.fromSeed`
- Read colors with `Theme.of(context).colorScheme`; don't hard-code them
- Component styles live in the `xxxTheme` fields of `ThemeData`

## Key terms

| 中文 | English |
|---|---|
| 主题 | theme |
| 配色方案 | color scheme |
| 种子色 | seed color |
| Material 3 | Material 3 |

## Ask AI

> Create theme.dart, generate the colors with ColorScheme.fromSeed, and replace the hard-coded Colors in the code with colors from Theme.of(context).colorScheme.

## Exercises

1. Give each habit icon a different color from the scheme (take turns with primary, secondary and tertiary).
