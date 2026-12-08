# Changelog

Notable changes to `smart_design_kit`. Pre-1.0: minor versions may change the
API, patch versions never do.

## 0.2.0

Preset re-specification against Keshab's four Pinterest references. **Breaking:**
the previous `ivory/bengal/midnight/vibrant` presets are gone.

### Added

- **`azure` / `leaf` / `noir` / `pop`** — four presets built to the Finpay,
  Cashpol+Leafora, Unify and quiz-kit directions, each with a complete light
  *and* dark palette. `azure` is the default light theme, `noir` the default
  dark one.
- **Per-preset shape character** — `SmartShapeForPreset` carries card / field /
  button / sheet radii and a pill-button flag (azure 16·12·pill28, leaf 24 glass,
  noir 16·14·14, pop 20), wired into the component themes.
- **Per-preset type character** — display/headline roles at the specs' tight
  **1.15** leading with `letterSpacing: -0.5` and weight 800 (700 on `noir`);
  `leaf` gets a `['Georgia', 'serif']` `fontFamilyFallback` for display roles
  when the caller supplies no `fontFamily`.
- **Glassmorphism** — `SmartPalette.isGlass` / `glassFill` (white 8%) /
  `glassBorder` (white 14%) for the Leafora dark card treatment, painted by
  `SmartHeroHeader` and `SmartStatTile`.
- **Gradients and accents** — `ctaGradient`, `accentGradient` (noir cyan→blue),
  `heroGradient` (per preset), `accentChips` (pop cyan/amber/pink) and an
  optional `radialGlow` for noir dark hero bands at 8–12% opacity.
- **`primaryText`** — a readable text variant of `primary`, so exact spec fills
  coexist with ≥ 4.5:1 text (pop violet on lavender, noir light blue on white).
- `SmartStatTone.cta` and `SmartBadgeTone.cta`, plus `SmartStatTile.gradient`
  for the Finpay/Unify gradient stat card.
- **Tests** — 76: spec hex assertions for all four presets, 14 contrast pairs ×
  8 preset/brightness combinations, radius and weight character per spec, glass
  and glow assertions, serif fallback behaviour, and widget tests for all four
  signature widgets in default and custom configurations.

### Changed

- `SmartShape.lg` is now 16 (Finpay card) and there is a `pill` token; the
  neutral scale is `sm 8 / md 12 / lg 16 / xl 24 / pill 28`.
- Signature widgets are fully theme-driven: no colour parameters anywhere.
- `SmartHeroHeader` gained `showGlow`; `SmartStatTile` gained `gradient`.

### Fixed

- Widget tests now `pumpAndSettle()` after pumping a themed app: `MaterialApp`
  animates theme changes, so a bare `pump()` test that swaps presets reads the
  *previous* palette mid-lerp.

### Compatibility

- Supports Flutter 3.22 through current stable. `package:flutter/material.dart`
  is still the entry point because `package:material_ui` only exists at the top
  of that range; the deprecation warning is scoped with
  `// ignore_for_file: deprecated_member_use` and `flutter analyze` stays clean.
- Zero third-party dependencies, no bundled fonts, nothing fetched at runtime.

## 0.1.0

First release: token-driven Material 3 theming with four curated light/dark
presets (`ivory`, `bengal`, `midnight`, `vibrant` — superseded in 0.2.0),
`SmartPalette`, `SmartShape`, `SmartType`, `SmartTokens` and the signature
widgets `SmartHeroHeader`, `SmartSectionTitle`, `SmartStatTile`, `SmartBadge`.
