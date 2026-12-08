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

## Structure

- `lib/` — `SmartTheme`, `SmartPreset`, `SmartPalette`, `SmartShape`, `SmartType`,
  signature widgets (`SmartHeroHeader`, `SmartSectionTitle`, `SmartStatTile`, …)
- `test/` — preset build + contrast + widget tests (the gate)
- `tool/preflight.py` — the standard pre-push check (runs on every push)

## Roadmap

Once landed: pin in `smart_kits_lab/tool/kit_pins.json`, re-export from
`smart_core`, adopt in `flutter-app-starter` so every new app is born styled,
and demo all presets side-by-side in `lab_app`.
