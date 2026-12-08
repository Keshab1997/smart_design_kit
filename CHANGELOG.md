# Changelog

All notable changes to `smart_design_kit`. The package is pre-1.0: minor
versions may change the API, patch versions never do.

## 0.1.0

First release — the design foundation.

### Added

- **Four curated presets** (`SmartPreset.ivory`, `bengal`, `midnight`,
  `vibrant`), each with a complete light *and* dark palette. `ivory` is the
  default light theme, `midnight` the default dark one.
- **`SmartPalette`** — immutable, fully specified colour tokens (primary,
  secondary, tertiary + their `on*` and `*Container` pairs, surfaces, outline,
  error, hero gradient) with `SmartTheme.palette(preset, brightness:)` to read
  them outside a `Theme` lookup.
- **`SmartTheme.light()` / `SmartTheme.dark()`** — one-call Material 3
  `ThemeData`: colour scheme, text theme, component themes (app bar, cards,
  buttons, inputs, chips, navigation bar, sheets, dialogs, snackbars,
  progress), plus `fontFamily` and `textScale` overrides.
- **`SmartShape`** — radius tokens `sm 8 / md 12 / lg 20 / xl 28`, pill radius
  and ready-made `card` / `button` / `input` / `dialog` `ShapeBorder`s.
- **`SmartType.scale()`** — the Material 3 type scale with explicit,
  Bengali-safe line heights (≥ 1.45; 1.6–1.7 for reading roles), documented in
  `dartdoc`.
- **Signature widgets** — `SmartHeroHeader`, `SmartSectionTitle`,
  `SmartStatTile` and `SmartBadge` (the fourth, justified in the README),
  all theme-driven with no colour arguments.
- **`SmartTokens`** — a `ThemeExtension` carrying the resolved palette so
  widgets recover raw tokens through `Theme.of(context)`.
- **Tests** — 59 of them: four presets × two brightnesses for theme build,
  text-role completeness/leading and ≥ 4.5:1 contrast on seven colour pairs per
  preset (local WCAG luminance helper); widget tests for every signature widget
  in default and custom configurations; `fontFamily`/`textScale` propagation.

### Notes

- Zero third-party dependencies (Flutter SDK only), no bundled fonts, nothing
  fetched at runtime.
- Compatible with Flutter 3.22 and current stable; the deprecated
  `package:flutter/material.dart` entry point is used deliberately because
  `package:material_ui` does not exist at the bottom of that range.
