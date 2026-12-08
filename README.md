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

Four curated identities, each with a complete light **and** dark palette. The
hex values below are the reference specs — `test/preset_theme_test.dart`
asserts every one of them exactly.

| preset | light | dark | character | good for |
|---|---|---|---|---|
| `azure` (default light) | Finpay | navy-tinted surfaces | white/`#F6F7FB`, electric blue `#3B5BFE`, w800 headlines @ 1.15 | fintech, khata, utilities |
| `leaf` | Cashpol | Leafora (glass) | cream `#F6F2E9`, forest `#17512F`, crimson `#C0392B`; serif display | eco, lifestyle, Bengali-first |
| `noir` (default dark) | Unify light | Unify | `#05070C`, cyan `#22D3EE` → blue `#3B82F6` CTA, radial glow | dashboards, AI, chat |
| `pop` | Pop light | Pop dark | lavender `#EDE7FE`, violet `#7C4DFF`, orange CTA `#F97316` | quiz, games, edtech |

### Colour tokens (light variants)

| token | `azure` | `leaf` | `noir` | `pop` |
|---|---|---|---|---|
| `surface` (bg) | `#F6F7FB` | `#F6F2E9` | `#FFFFFF` | `#EDE7FE` |
| `surfaceContainer` | `#FFFFFF` | `#FFFFFF` | `#FFFFFF` | `#FFFFFF` |
| `onSurface` (ink) | `#12131A` | `#1C2B22` | `#0A1220` | `#1F2430` |
| `onSurfaceVariant` (sub) | `#6B6D7A` | `#55635A` | `#5C6675` | `#5B6274` |
| `primary` | `#3B5BFE` | `#17512F` | `#1D4ED8` | `#7C4DFF` |
| `primaryContainer` | `#E4E9FF` | `#DDEBDD` | `#DCE6FF` | `#E7DEFF` |
| `secondary` | `#0F7F73` | `#C0392B` | `#3B82F6` | `#04664B` |
| `tertiary` | `#6D84FF` | `#8A6A2F` | `#0E7490` | `#C2530A` |
| `cta` | `#3B5BFE` | `#17512F` | `#3B82F6` | `#F97316` |
| `outline` | `#E6E8F2` | `#D9D2C2` | `#D8DFE9` | `#D6CCF2` |
| hero gradient | `#3B5BFE`→`#6D84FF` | `#17512F`→`#2F7A4E` | `#0E7490`→`#1D4ED8` | `#C9B6F5`→`#E8DEFF` |

### Colour tokens (dark variants — spec-exact anchors)

| token | `azure` | `leaf` (Leafora) | `noir` (Unify) | `pop` |
|---|---|---|---|---|
| `surface` | `#0B1020` | `#16251C` | `#05070C` | `#17142B` |
| `surfaceContainer` | `#121931` | glass: white 8% | `#0D131C` | `#252044` |
| `onSurface` | `#E8EAF3` | `#EEF3E8` | `#E7ECF3` | `#F2EFFF` |
| `onSurfaceVariant` | `#A8AEC4` | `#A9BBAE` | `#8B96A5` | `#B8AEE0` |
| `primary` | `#8CA0FF` | `#BFD8A8` (sage btn) | `#22D3EE` (cyan) | `#B39DFF` |
| `outline` / border | `#3A4570` | white 14% | `#1B2532` | `#4A4270` |
| CTA gradient | `#3B5BFE`→`#6D84FF` | `#BFD8A8`→`#8FB57A` | `#22D3EE`→`#3B82F6` | `#F97316`→`#F472B6` |

`leaf` dark is the glassmorphic treatment: cards are **white 8% fill with a
white 14% border at radius 24** over the `#16251C` base, cream `#EEF3E8` text,
sage `#BFD8A8` buttons on dark-green ink. Read raw tokens directly:

```dart
final SmartPalette p = SmartTheme.palette(
  SmartPreset.leaf,
  brightness: Brightness.dark,
);
p.isGlass;      // true — paint a translucent card
p.glassFill;    // white @ 8%
p.glassBorder;  // white @ 14%
```

Every foreground/background pair the kit ships is asserted at **≥ 4.5:1** (WCAG
luminance helper in the test file). Where a spec hex is a *fill* but too light
to be body text on its own surface (`pop` `#7C4DFF` on lavender is 4.00:1;
`noir` light `#3B82F6` on white is 3.68:1) the palette carries a separate
`primaryText` used for text and icons while `primary` keeps the exact spec
value — the brand hex is never silently altered and nothing renders below
4.5:1.

### Reference

Preset directions are Keshab's picks from these Pinterest UI-kit references
(attribution only — **no image assets are committed or shipped**; the written
spec above is authoritative):

- `azure` — "Finpay" finance app UI kit (clean white/electric-blue fintech)
- `leaf` — "Cashpol" light + "Leafora" dark green glassmorphism app UI
- `noir` — "Unify" dark-mode dashboard UI with cyan/blue accents
- `pop` — quiz / edtech UI kit with lavender, violet and orange CTA

## Copy-paste `MaterialApp` per preset

```dart
// azure — the default light theme (Finpay)
MaterialApp(
  theme: SmartTheme.light(),
  darkTheme: SmartTheme.dark(),
  themeMode: ThemeMode.system,
);
```

```dart
// leaf — Cashpol light + Leafora dark glass (serif display by default)
MaterialApp(
  theme: SmartTheme.light(preset: SmartPreset.leaf),
  darkTheme: SmartTheme.dark(preset: SmartPreset.leaf),
);
```

```dart
// noir — the default dark theme (Unify)
MaterialApp(
  theme: SmartTheme.light(preset: SmartPreset.noir),
  darkTheme: SmartTheme.dark(),
);
```

```dart
// pop — quiz / games / edtech
MaterialApp(
  theme: SmartTheme.light(preset: SmartPreset.pop),
  darkTheme: SmartTheme.dark(preset: SmartPreset.pop),
  builder: (context, child) => MediaQuery.withClampedTextScaling(
    minScaleFactor: 1.0,
    maxScaleFactor: 1.3,
    child: child!,
  ),
);
```

Honour an in-app text-size preference without reshaping the scale:

```dart
SmartTheme.light(preset: SmartPreset.leaf, textScale: userScale);
```

## Signature widgets

Four theme-driven widgets; none take colour arguments.

| widget | what it is | why it exists |
|---|---|---|
| `SmartHeroHeader` | per-preset band: Finpay blue gradient · Leafora **glass card** · Unify tonal + **radial glow** · Pop lavender gradient. Optional badge / leading / trailing / child | every app hand-rolled a gradient `Container` with hardcoded hex |
| `SmartSectionTitle` | title + optional subtitle + trailing action + optional tinted icon chip | replaces the ad-hoc `Row(Text, TextButton)`, keeps section rhythm identical |
| `SmartStatTile` | label / value / icon card in four tones, optional caption, optional `gradient: true` for the CTA gradient stat card | the unit of every dashboard; tone-as-enum keeps it on-palette |
| `SmartBadge` | small tonal pill, four tones (incl. `cta`), two sizes, optional icon | **the fourth widget I added** — statuses/counts were rebuilt per screen as `Container` + a literal `Color(0xFF…)`, which is how a curated palette stops looking curated |

```dart
SmartHeroHeader(
  title: 'খরচ ডায়েরি',
  subtitle: 'এই মাসের হিসাব',
  badge: const SmartBadge('Pro'),
  child: Row(
    children: const <Widget>[
      Expanded(
        child: SmartStatTile(label: 'আয়', value: '৳ ৩,০০০', gradient: true),
      ),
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

Widgets recover tokens through a `ThemeExtension` (`SmartTokens`), so they
survive `Theme()` overrides and degrade to the default preset in a plain
`MaterialApp` instead of throwing.

## Shape tokens

`SmartShape` is the neutral scale (`sm 8 / md 12 / lg 16 / xl 24 / pill`), and
`SmartShapeForPreset` is each preset's actual character, wired into the
component themes:

| preset | card | field | button | sheet |
|---|---|---|---|---|
| `azure` | 16 | 12 | **pill 28, full-width** | 24 |
| `leaf` | **24 (glass)** | 16 | 24 | 24 |
| `noir` | 16 | 14 | 14 | 18 |
| `pop` | 20 | 20 | 20 | 24 |

## Bengali type scale

`SmartType.scale()` sets an explicit `height` on every Material 3 role. Display
and headline roles use the specs' tight editorial leading — **1.15 with
letterSpacing −0.5 and weight 800** (Finpay; 700 on `noir`) — which is safe
because those roles are ≥ 24 px. Everything below that never drops below
**1.45**, and the two reading roles sit at **1.7**: Bengali stacks matras above
the baseline and descenders below it, so Latin-tuned leading crowds or clips
glyphs, and widening the line box is the only fix that does not change type
size. Reasoning is in the `SmartType` dartdoc.

```dart
SmartTheme.light(
  preset: SmartPreset.leaf,
  fontFamily: 'Noto Sans Bengali',   // your bundled font; the kit ships none
  textScale: 1.0,
);
```

## Checks

```bash
flutter analyze          # clean, --fatal-infos friendly
flutter test             # 76 tests: spec hexes, contrast, type, widgets
python3 tool/preflight.py
```

## Structure

- `lib/` — `SmartTheme`, `SmartPreset` (`azure`/`leaf`/`noir`/`pop`), `SmartPalette`,
  `SmartShape` + `SmartShapeForPreset`, `SmartType`, `SmartTokens`, and the four
  signature widgets
- `test/` — preset build + contrast + widget tests (the gate)
- `tool/preflight.py` — the standard pre-push check (runs on every push)

## Adding a preset (standing workflow)

Canonical copy of this agreement lives in
[`agent-bootstrap/DESIGN_WORKFLOW.md`](https://github.com/Keshab1997/agent-bootstrap/blob/main/DESIGN_WORKFLOW.md)
— read it before designing any new app. Short version: **no universal look;
a new app follows ITS OWN design reference from Keshab; presets are opt-in
convenience, never a requirement.**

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
