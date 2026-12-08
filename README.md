# smart_design_kit

The design foundation that makes Keshab1997 Flutter apps **stop looking like
default Material** — token-driven Material 3 theming, four curated light/dark
presets, a Bangla-friendly type scale, shape tokens, and a few signature
widgets. One import, one `ThemeData`.

## Why

Apps wired from the kit ecosystem still shipped the stock Material palette —
they worked, but they *looked* ordinary. This kit fixes the look the same way
`smart_core` fixed the wiring: one package, curated defaults, zero config to
start, every knob available when you want it.

## Presets

| preset | brightness | mood | good for |
|---|---|---|---|
| `ivory` (default light) | light | warm cream + ink + deep accent — premium editorial | finance, utilities, khata |
| `bengal` | light | deep green + gold — cultural, festive | Bengali-first consumer apps |
| `midnight` (default dark) | dark | blue-black + electric cyan/violet — modern | chat, AI, dashboards |
| `vibrant` | light | high-energy magenta/orange — youth | quiz, games, edtech |

Every preset ships complete light **and** dark `ColorScheme`s with tested
contrast pairs.

## Adopt

```yaml
dependencies:
  smart_design_kit:
    git:
      url: https://github.com/Keshab1997/smart_design_kit.git
```

```dart
import 'package:smart_design_kit/smart_design_kit.dart';

MaterialApp(
  theme: SmartTheme.light(preset: SmartPreset.bengal),
  darkTheme: SmartTheme.dark(preset: SmartPreset.midnight),
  ...
);
```

Pass `fontFamily:` to match your app's bundled Bengali/Latin font — the kit
ships no fonts and fetches nothing at runtime.

## Colour tokens

Every preset defines every role explicitly — no seed-only derivation — so the
palette reads as a designed identity rather than a tinted grey. Hex values for
the light theme of each preset:

| token | `ivory` | `bengal` | `midnight` | `vibrant` |
|---|---|---|---|---|
| `primary` | `#9E3B26` | `#0F5132` | `#4A4FC4` | `#B0126B` |
| `onPrimary` | `#FFFFFF` | `#FFFFFF` | `#FFFFFF` | `#FFFFFF` |
| `primaryContainer` | `#FFDBCF` | `#D5E8D9` | `#E0E0FF` | `#FFD9E6` |
| `secondary` | `#2F6B4F` | `#8C6D1F` | `#00707D` | `#A03A00` |
| `tertiary` | `#7A4E1E` | `#7D2E2E` | `#8B3FB8` | `#4B2E9E` |
| `surface` | `#FBF5EC` | `#FBF8F0` | `#F7F7FC` | `#FFF8F6` |
| `onSurface` | `#221D17` | `#1B1C17` | `#191C2B` | `#231A1C` |
| `surfaceContainer` | `#FFFBF5` | `#FFFCF4` | `#FFFFFB` | `#FFFFFB` |
| `outline` | `#857465` | `#767868` | `#757A8E` | `#897179` |
| hero gradient | `#9E3B26` → `#2F6B4F` | `#0F5132` → `#8C6D1F` | `#4A4FC4` → `#00707D` | `#B0126B` → `#A03A00` |

Dark palettes ship the matching lifted accents (`ivory` dark primary
`#FFB4A0`, `bengal` `#8FD3A8`, `midnight` `#7DE2F0`, `vibrant` `#FFB0CE`).
Ask for any of them at runtime:

```dart
final SmartPalette p = SmartTheme.palette(
  SmartPreset.ivory,
  brightness: Brightness.dark,
);
```

All seven foreground/background pairs per preset and brightness are asserted at
**≥ 4.5:1** in `test/preset_theme_test.dart` (a local WCAG luminance helper —
no third-party contrast package).

## Copy-paste `MaterialApp` per preset

```dart
// ivory — the default light theme
MaterialApp(
  theme: SmartTheme.light(),
  darkTheme: SmartTheme.dark(),
  themeMode: ThemeMode.system,
);
```

```dart
// bengal — Bengali-first consumer apps
MaterialApp(
  theme: SmartTheme.light(preset: SmartPreset.bengal),
  darkTheme: SmartTheme.dark(preset: SmartPreset.bengal),
);
```

```dart
// midnight — chat, AI, dashboards (the default dark theme)
MaterialApp(
  theme: SmartTheme.light(preset: SmartPreset.midnight),
  darkTheme: SmartTheme.dark(),
);
```

```dart
// vibrant — quiz, games, edtech
MaterialApp(
  theme: SmartTheme.light(preset: SmartPreset.vibrant),
  darkTheme: SmartTheme.dark(preset: SmartPreset.vibrant),
  builder: (context, child) => MediaQuery.withClampedTextScaling(
    minScaleFactor: 1.0,
    maxScaleFactor: 1.3,
    child: child!,
  ),
);
```

Honour an in-app text-size preference without reshaping the scale:

```dart
SmartTheme.light(preset: SmartPreset.bengal, textScale: userScale);
```

## Signature widgets

Four theme-driven widgets; none take colour arguments.

| widget | what it is | why it exists |
|---|---|---|
| `SmartHeroHeader` | tonal/gradient hero band from the preset's `heroGradient`, with optional badge, leading/trailing slots and arbitrary `child` | every app was hand-rolling a gradient `Container` with hardcoded hex |
| `SmartSectionTitle` | title + optional subtitle + optional trailing action + optional tinted icon | replaces the ad-hoc `Row(Text, TextButton)` and keeps section rhythm identical |
| `SmartStatTile` | label / value / icon card in three preset tones, optional caption, optional tap | the unit of every dashboard; tone-as-enum keeps it on-palette |
| `SmartBadge` | small tonal pill, three tones, two sizes, optional icon | **the fourth widget I added** — statuses/counts were being rebuilt as `Container` + a literal `Color(0xFF…)`, which is exactly how a curated palette stops looking curated |

```dart
SmartHeroHeader(
  title: 'খরচ ডায়েরি',
  subtitle: 'এই মাসের হিসাব',
  badge: const SmartBadge('Pro'),
  child: Row(
    children: const <Widget>[
      Expanded(child: SmartStatTile(label: 'আয়', value: '৳ ৩,০০০')),
      SizedBox(width: 12),
      Expanded(
        child: SmartStatTile(
          label: 'খরচ',
          value: '৳ ২,৪০০',
          tone: SmartStatTone.secondary,
        ),
      ),
    ],
  ),
)
```

Widgets read the active palette through a `ThemeExtension` (`SmartTokens`), so
they work inside `Theme()` overrides and degrade to the default preset in a
plain `MaterialApp` instead of throwing.

## Bengali type scale

`SmartType.scale()` sets an explicit `height` on every Material 3 role — never
below **1.45**, 1.6–1.7 for the reading roles. Bengali stacks matras above the
baseline and descenders below it, so Material's Latin-tuned leading crowds or
clips glyphs; widening the line box is the only fix that does not change the
type size. `dartdoc` on `SmartType` carries the reasoning.

```dart
SmartTheme.light(
  preset: SmartPreset.bengal,
  fontFamily: 'Noto Sans Bengali',   // your bundled font; the kit ships none
  textScale: 1.0,
);
```

## Checks

```bash
flutter analyze          # clean, --fatal-infos friendly
flutter test             # 59 tests: contrast, themes, type, widgets
python3 tool/preflight.py
```

## Structure

- `lib/` — `SmartTheme`, `SmartPreset`, `SmartPalette`, `SmartShape`, `SmartType`,
  signature widgets (`SmartHeroHeader`, `SmartSectionTitle`, `SmartStatTile`, …)
- `test/` — preset build + contrast + widget tests (the gate)
- `tool/preflight.py` — the standard pre-push check (runs on every push)

## Adding a preset (standing workflow)

Like a design somewhere (Pinterest, Dribbble, anywhere)? Hand it over in any
of these forms:

1. **Paste the image directly** into the Captain chat, or
2. **Drop the pin/URL** — the Captain downloads and studies it, or
3. **Save the file** into the workspace (`images/…`) and say the path.

What happens next, automatically:

- Captain extracts an exact spec from it (hex palette, radii, type weight and
  spacing, component patterns) exactly like the azure/leaf/noir/pop presets;
- the spec goes into a worker brief → the preset is built with tests and lands;
- once re-exported from `smart_core`, **every app can use it in one line** —
  a new preset is just `SmartPreset.<name>`, no app rewiring.

Prefer to see it first? Presets are demoed side-by-side in
`smart_kits_lab/lab_app` before anything adopts them. Want a one-off look for
a single app instead of a shared preset? Build it from the same tokens —
`SmartPalette` / `SmartShape` / `SmartType` are public API for that.

## Roadmap

Once landed: pin in `smart_kits_lab/tool/kit_pins.json`, re-export from
`smart_core`, adopt in `flutter-app-starter` so every new app is born styled,
and demo all presets side-by-side in `lab_app`.
