# AGENTS.md — `smart_design_kit`

## Package Overview
`smart_design_kit` is the reference-driven design system for Keshab1997 Flutter apps:
- `SmartPreset` — four presets (**azure / leaf / noir / pop**), each extracted from a real reference board (see README "Reference" + agent-bootstrap DESIGN_WORKFLOW.md)
- `SmartTheme.light/.dark/.palette` — Material 3 ThemeData factory + `SmartPalette`/`SmartShape`/`SmartType` tokens
- Signature widgets: `SmartBadge`, `SmartHeroHeader`, `SmartSectionTitle`, `SmartStatTile`

## Guardrails
- **No invented aesthetics** — presets come only from approved reference boards; a new look needs a new spec, never a tweak of an existing preset
- Flutter-only dependencies (`flutter`, `flutter_lints`) — no platform channels, no network, no code generation
- Public API changes go through `test/smart_theme_test.dart` + barrel doc examples; run `flutter analyze` and `flutter test` before pushing
- Never commit reference images — README links only (attribution)
