// ignore_for_file: deprecated_member_use
// See CHANGELOG "Compatibility" — package:flutter/material.dart is used
// deliberately to keep the Flutter 3.22 floor working.

import 'package:flutter/material.dart';

import 'preset.dart';

/// An immutable, fully specified colour palette for one preset at one
/// brightness.
///
/// The fields named in the preset specs (background, ink, brand primary,
/// crimson, cyan, lavender, …) are carried **verbatim** as [surface],
/// [onSurface], [primary], [secondary], [tertiary], [onSurfaceVariant] and
/// [surfaceContainer]. A few additional roles ([primaryText], [ctaGradient],
/// [accentGradient], [glassBorder], …) exist because reading text *on* a brand
/// fill needs a different colour than the fill itself — a spec hex such as
/// `#F97316` is right for a button background and wrong for body text on
/// `#EDE7FE`.
///
/// Every foreground/background pair the kit ships is asserted at **≥ 4.5:1**
/// in `test/preset_theme_test.dart`, with a documented 3:1 exception list for
/// text that is only ever ≥ 24 px / bold (WCAG large text).
@immutable
class SmartPalette {
  /// Creates a palette. Prefer [SmartPalette.of] or `SmartTheme.palette`.
  const SmartPalette({
    required this.preset,
    required this.brightness,
    required this.primary,
    required this.onPrimary,
    required this.primaryContainer,
    required this.onPrimaryContainer,
    required this.primaryText,
    required this.secondary,
    required this.onSecondary,
    required this.secondaryContainer,
    required this.onSecondaryContainer,
    required this.tertiary,
    required this.onTertiary,
    required this.tertiaryContainer,
    required this.onTertiaryContainer,
    required this.surface,
    required this.onSurface,
    required this.onSurfaceVariant,
    required this.surfaceContainer,
    required this.surfaceContainerHigh,
    required this.surfaceContainerHighest,
    required this.outline,
    required this.outlineVariant,
    required this.error,
    required this.onError,
    required this.cta,
    required this.onCta,
    required this.ctaGradient,
    required this.accentGradient,
    required this.heroGradient,
    required this.accentChips,
    this.glassFill,
    this.glassBorder,
    this.radialGlow,
    this.displayFontFallback = const <String>[],
  });

  /// The preset this palette belongs to.
  final SmartPreset preset;

  /// The brightness this palette was built for.
  final Brightness brightness;

  /// Brand colour — the exact spec hex.
  final Color primary;

  /// Text/icons drawn on [primary].
  final Color onPrimary;

  /// Tinted brand surface (chips, selected rows).
  final Color primaryContainer;

  /// Text/icons drawn on [primaryContainer].
  final Color onPrimaryContainer;

  /// [primary] adjusted to be **readable as text** on [surface]/[surfaceContainer].
  ///
  /// Equal to [primary] when the spec hex already passes; darker in the light
  /// variants where it does not (e.g. `pop` `#7C4DFF` → `#6B3BE0`).
  final Color primaryText;

  /// Secondary accent (spec: `leaf` crimson, `noir` accent blue, `pop` mint).
  final Color secondary;

  /// Text/icons drawn on [secondary].
  final Color onSecondary;

  /// Tinted secondary surface.
  final Color secondaryContainer;

  /// Text/icons drawn on [secondaryContainer].
  final Color onSecondaryContainer;

  /// Tertiary accent (spec: `noir` cyan, `pop` lavender-derived violet).
  final Color tertiary;

  /// Text/icons drawn on [tertiary].
  final Color onTertiary;

  /// Tinted tertiary surface.
  final Color tertiaryContainer;

  /// Text/icons drawn on [tertiaryContainer].
  final Color onTertiaryContainer;

  /// Page background (spec: `azure` `#F6F7FB`, `leaf` cream, `noir` `#05070C`,
  /// `pop` `#EDE7FE` / `#17142B`).
  final Color surface;

  /// Primary text colour (spec "ink" / "text").
  final Color onSurface;

  /// Secondary text — subtitles, captions, metadata.
  final Color onSurfaceVariant;

  /// Raised card surface (spec: `noir` card `#0D131C`, `pop` card `#252044`).
  final Color surfaceContainer;

  /// Mid-emphasis raised surface.
  final Color surfaceContainerHigh;

  /// Highest-emphasis raised surface.
  final Color surfaceContainerHighest;

  /// Visible borders and dividers (spec: `azure` `#E6E8F2`, `noir` `#1B2532`).
  final Color outline;

  /// Hairline / decorative dividers.
  final Color outlineVariant;

  /// Destructive / validation colour.
  final Color error;

  /// Text/icons drawn on [error].
  final Color onError;

  /// Call-to-action fill when it differs from [primary] (spec: `pop` orange
  /// `#F97316`). Equals [primary] on the other presets.
  final Color cta;

  /// Text/icons drawn on [cta].
  final Color onCta;

  /// Two-stop gradient for CTA buttons and stat cards.
  final List<Color> ctaGradient;

  /// Two-stop accent gradient (spec: `noir` cyan → blue).
  final List<Color> accentGradient;

  /// Two-stop gradient for [SmartHeroHeader] bands.
  final List<Color> heroGradient;

  /// Multicolour chip accent set (spec: `pop` cyan/amber/pink; other presets
  /// use their own accents so chips stay on-identity).
  final List<Color> accentChips;

  /// Glass-card fill — white at low alpha over [surface].
  ///
  /// Only `leaf` dark (Leafora) sets this; `null` means "use
  /// [surfaceContainer] like every other preset".
  final Color? glassFill;

  /// Glass-card hairline — white at low alpha.
  final Color? glassBorder;

  /// Optional radial glow colour for `noir` hero bands (8–12% opacity).
  final Color? radialGlow;

  /// Font families used for *display* roles when the caller passes no
  /// [fontFamily] — `leaf` uses a serif fallback chain, per the Cashpol spec.
  final List<String> displayFontFallback;

  /// Whether this palette paints glass cards.
  bool get isGlass => glassFill != null;

  /// The palette for [preset] at [brightness].
  static SmartPalette of(SmartPreset preset, Brightness brightness) {
    final bool isDark = brightness == Brightness.dark;
    return switch (preset) {
      SmartPreset.azure => isDark ? _azureDark : _azureLight,
      SmartPreset.leaf => isDark ? _leafDark : _leafLight,
      SmartPreset.noir => isDark ? _noirDark : _noirLight,
      SmartPreset.pop => isDark ? _popDark : _popLight,
    };
  }

  // ------------------------------------------------------------------ azure
  /// Finpay: `#F6F7FB` bg, white surface, ink `#12131A`, blue `#3B5BFE`.
  static const SmartPalette _azureLight = SmartPalette(
    preset: SmartPreset.azure,
    brightness: Brightness.light,
    primary: Color(0xFF3B5BFE),
    onPrimary: Color(0xFFFFFFFF),
    primaryContainer: Color(0xFFE4E9FF),
    onPrimaryContainer: Color(0xFF12204F),
    primaryText: Color(0xFF2A47D8),
    secondary: Color(0xFF0F7F73),
    onSecondary: Color(0xFFFFFFFF),
    secondaryContainer: Color(0xFFD6F5F0),
    onSecondaryContainer: Color(0xFF06302B),
    tertiary: Color(0xFF6D84FF),
    onTertiary: Color(0xFF12204F),
    tertiaryContainer: Color(0xFFEDF0FF),
    onTertiaryContainer: Color(0xFF12204F),
    surface: Color(0xFFF6F7FB),
    onSurface: Color(0xFF12131A),
    onSurfaceVariant: Color(0xFF6B6D7A),
    surfaceContainer: Color(0xFFFFFFFF),
    surfaceContainerHigh: Color(0xFFF0F2F8),
    surfaceContainerHighest: Color(0xFFE9EBF3),
    outline: Color(0xFFE6E8F2),
    outlineVariant: Color(0xFFEFF1F7),
    error: Color(0xFFB3261E),
    onError: Color(0xFFFFFFFF),
    cta: Color(0xFF3B5BFE),
    onCta: Color(0xFFFFFFFF),
    ctaGradient: <Color>[Color(0xFF3B5BFE), Color(0xFF6D84FF)],
    accentGradient: <Color>[Color(0xFF3B5BFE), Color(0xFF0F7F73)],
    heroGradient: <Color>[Color(0xFF3B5BFE), Color(0xFF6D84FF)],
    accentChips: <Color>[Color(0xFF3B5BFE), Color(0xFF0F7F73), Color(0xFF6D84FF)],
  );

  /// Azure on navy-tinted surfaces, accents lifted for contrast.
  static const SmartPalette _azureDark = SmartPalette(
    preset: SmartPreset.azure,
    brightness: Brightness.dark,
    primary: Color(0xFF8CA0FF),
    onPrimary: Color(0xFF0B1436),
    primaryContainer: Color(0xFF23306B),
    onPrimaryContainer: Color(0xFFDCE2FF),
    primaryText: Color(0xFF8CA0FF),
    secondary: Color(0xFF5FE3D2),
    onSecondary: Color(0xFF00312B),
    secondaryContainer: Color(0xFF0B4240),
    onSecondaryContainer: Color(0xFFB8F5EC),
    tertiary: Color(0xFFB6C2FF),
    onTertiary: Color(0xFF131A3A),
    tertiaryContainer: Color(0xFF2B3566),
    onTertiaryContainer: Color(0xFFE3E7FF),
    surface: Color(0xFF0B1020),
    onSurface: Color(0xFFE8EAF3),
    onSurfaceVariant: Color(0xFFA8AEC4),
    surfaceContainer: Color(0xFF121931),
    surfaceContainerHigh: Color(0xFF1A2340),
    surfaceContainerHighest: Color(0xFF232E4F),
    outline: Color(0xFF3A4570),
    outlineVariant: Color(0xFF232C4E),
    error: Color(0xFFFFB4AB),
    onError: Color(0xFF690005),
    cta: Color(0xFF3B5BFE),
    onCta: Color(0xFFFFFFFF),
    ctaGradient: <Color>[Color(0xFF3B5BFE), Color(0xFF6D84FF)],
    accentGradient: <Color>[Color(0xFF8CA0FF), Color(0xFF5FE3D2)],
    heroGradient: <Color>[Color(0xFF23306B), Color(0xFF3B5BFE)],
    accentChips: <Color>[Color(0xFF8CA0FF), Color(0xFF5FE3D2), Color(0xFFB6C2FF)],
  );

  // ------------------------------------------------------------------- leaf
  /// Cashpol: cream `#F6F2E9` bg, white surface, forest `#17512F`, crimson
  /// `#C0392B`, ink `#1C2B22`.
  static const SmartPalette _leafLight = SmartPalette(
    preset: SmartPreset.leaf,
    brightness: Brightness.light,
    primary: Color(0xFF17512F),
    onPrimary: Color(0xFFFFFFFF),
    primaryContainer: Color(0xFFDDEBDD),
    onPrimaryContainer: Color(0xFF0B2C1A),
    primaryText: Color(0xFF17512F),
    secondary: Color(0xFFC0392B),
    onSecondary: Color(0xFFFFFFFF),
    secondaryContainer: Color(0xFFF7DCD6),
    onSecondaryContainer: Color(0xFF4A0F08),
    tertiary: Color(0xFF8A6A2F),
    onTertiary: Color(0xFFFFF8E6),
    tertiaryContainer: Color(0xFFF2E6C9),
    onTertiaryContainer: Color(0xFF2E2100),
    surface: Color(0xFFF6F2E9),
    onSurface: Color(0xFF1C2B22),
    onSurfaceVariant: Color(0xFF55635A),
    surfaceContainer: Color(0xFFFFFFFF),
    surfaceContainerHigh: Color(0xFFF1EDE2),
    surfaceContainerHighest: Color(0xFFEAE4D6),
    outline: Color(0xFFD9D2C2),
    outlineVariant: Color(0xFFE9E3D5),
    error: Color(0xFFB3261E),
    onError: Color(0xFFFFFFFF),
    cta: Color(0xFF17512F),
    onCta: Color(0xFFFFFFFF),
    ctaGradient: <Color>[Color(0xFF17512F), Color(0xFF2F7A4E)],
    accentGradient: <Color>[Color(0xFF17512F), Color(0xFFC0392B)],
    heroGradient: <Color>[Color(0xFF17512F), Color(0xFF2F7A4E)],
    accentChips: <Color>[Color(0xFF17512F), Color(0xFFC0392B), Color(0xFF8A6A2F)],
    // Cashpol uses a serif for display roles.
    displayFontFallback: <String>['Georgia', 'serif'],
  );

  /// Leafora: base `#16251C`, **glass cards** (white 8% + white 14% border,
  /// radius 24), cream text `#EEF3E8`, sage `#BFD8A8` on dark green ink.
  static const SmartPalette _leafDark = SmartPalette(
    preset: SmartPreset.leaf,
    brightness: Brightness.dark,
    primary: Color(0xFFBFD8A8),
    onPrimary: Color(0xFF16251C),
    primaryContainer: Color(0xFF2C4632),
    onPrimaryContainer: Color(0xFFDCEFC6),
    primaryText: Color(0xFFBFD8A8),
    secondary: Color(0xFFE9887A),
    onSecondary: Color(0xFF33100A),
    secondaryContainer: Color(0xFF4C221B),
    onSecondaryContainer: Color(0xFFFFDAD3),
    tertiary: Color(0xFFD9C48A),
    onTertiary: Color(0xFF2A2000),
    tertiaryContainer: Color(0xFF443803),
    onTertiaryContainer: Color(0xFFF6E6B8),
    surface: Color(0xFF16251C),
    onSurface: Color(0xFFEEF3E8),
    onSurfaceVariant: Color(0xFFA9BBAE),
    surfaceContainer: Color(0xFF1E3027),
    surfaceContainerHigh: Color(0xFF26382E),
    surfaceContainerHighest: Color(0xFF2F4237),
    outline: Color(0xFF46594C),
    outlineVariant: Color(0xFF2C3D32),
    error: Color(0xFFFFB4AB),
    onError: Color(0xFF690005),
    cta: Color(0xFFBFD8A8),
    onCta: Color(0xFF16251C),
    ctaGradient: <Color>[Color(0xFFBFD8A8), Color(0xFF8FB57A)],
    accentGradient: <Color>[Color(0xFFBFD8A8), Color(0xFFE9887A)],
    heroGradient: <Color>[Color(0xFF1E3027), Color(0xFF2C4632)],
    accentChips: <Color>[Color(0xFFBFD8A8), Color(0xFFE9887A), Color(0xFFD9C48A)],
    glassFill: Color(0x14FFFFFF),
    glassBorder: Color(0x24FFFFFF),
    displayFontFallback: <String>['Georgia', 'serif'],
  );

  // ------------------------------------------------------------------- noir
  /// Unify light: white bg, navy ink `#0A1220`, same cyan/blue accents.
  static const SmartPalette _noirLight = SmartPalette(
    preset: SmartPreset.noir,
    brightness: Brightness.light,
    primary: Color(0xFF1D4ED8),
    onPrimary: Color(0xFFFFFFFF),
    primaryContainer: Color(0xFFDCE6FF),
    onPrimaryContainer: Color(0xFF06122E),
    primaryText: Color(0xFF1D4ED8),
    secondary: Color(0xFF3B82F6),
    onSecondary: Color(0xFF0A1220),
    secondaryContainer: Color(0xFFE3EDFF),
    onSecondaryContainer: Color(0xFF06122E),
    tertiary: Color(0xFF0E7490),
    onTertiary: Color(0xFFD6F2F9),
    tertiaryContainer: Color(0xFFD6F2F9),
    onTertiaryContainer: Color(0xFF00272F),
    surface: Color(0xFFFFFFFF),
    onSurface: Color(0xFF0A1220),
    onSurfaceVariant: Color(0xFF5C6675),
    surfaceContainer: Color(0xFFFFFFFF),
    surfaceContainerHigh: Color(0xFFF4F6FA),
    surfaceContainerHighest: Color(0xFFEBEFF6),
    outline: Color(0xFFD8DFE9),
    outlineVariant: Color(0xFFEAEEF5),
    error: Color(0xFFB3261E),
    onError: Color(0xFFFFFFFF),
    cta: Color(0xFF3B82F6),
    onCta: Color(0xFF0A1220),
    ctaGradient: <Color>[Color(0xFF22D3EE), Color(0xFF3B82F6)],
    accentGradient: <Color>[Color(0xFF0E7490), Color(0xFF1D4ED8)],
    // White text stays legible across the whole cyan→blue band (large text).
    heroGradient: <Color>[Color(0xFF0E7490), Color(0xFF1D4ED8)],
    accentChips: <Color>[Color(0xFF1D4ED8), Color(0xFF0E7490), Color(0xFF3B82F6)],
  );

  /// Unify dark: bg `#05070C`, card `#0D131C`, border `#1B2532`, cyan
  /// `#22D3EE` + blue `#3B82F6` CTA gradient with a radial glow.
  static const SmartPalette _noirDark = SmartPalette(
    preset: SmartPreset.noir,
    brightness: Brightness.dark,
    primary: Color(0xFF22D3EE),
    onPrimary: Color(0xFF05070C),
    primaryContainer: Color(0xFF0B3944),
    onPrimaryContainer: Color(0xFFB6F4FD),
    primaryText: Color(0xFF22D3EE),
    secondary: Color(0xFF60A5FA),
    onSecondary: Color(0xFF05070C),
    secondaryContainer: Color(0xFF1B2E52),
    onSecondaryContainer: Color(0xFFD6E4FF),
    tertiary: Color(0xFF3B82F6),
    onTertiary: Color(0xFF05070C),
    tertiaryContainer: Color(0xFF12294D),
    onTertiaryContainer: Color(0xFFD6E4FF),
    surface: Color(0xFF05070C),
    onSurface: Color(0xFFE7ECF3),
    onSurfaceVariant: Color(0xFF8B96A5),
    surfaceContainer: Color(0xFF0D131C),
    surfaceContainerHigh: Color(0xFF141C27),
    surfaceContainerHighest: Color(0xFF1B2532),
    outline: Color(0xFF1B2532),
    outlineVariant: Color(0xFF141C27),
    error: Color(0xFFFFB4AB),
    onError: Color(0xFF690005),
    cta: Color(0xFF22D3EE),
    onCta: Color(0xFF05070C),
    ctaGradient: <Color>[Color(0xFF22D3EE), Color(0xFF3B82F6)],
    accentGradient: <Color>[Color(0xFF22D3EE), Color(0xFF3B82F6)],
    heroGradient: <Color>[Color(0xFF0B3944), Color(0xFF12294D)],
    accentChips: <Color>[Color(0xFF22D3EE), Color(0xFF3B82F6), Color(0xFF60A5FA)],
    radialGlow: Color(0x1A22D3EE),
  );

  // -------------------------------------------------------------------- pop
  /// Pop light: lavender `#EDE7FE` bg, white cards, violet `#7C4DFF`, orange
  /// CTA `#F97316`, mint `#A7F3D0`, multicolour chips.
  static const SmartPalette _popLight = SmartPalette(
    preset: SmartPreset.pop,
    brightness: Brightness.light,
    primary: Color(0xFF7C4DFF),
    onPrimary: Color(0xFFFFFFFF),
    primaryContainer: Color(0xFFE7DEFF),
    onPrimaryContainer: Color(0xFF24104F),
    primaryText: Color(0xFF6B3BE0),
    secondary: Color(0xFF04664B),
    onSecondary: Color(0xFFFFFFFF),
    secondaryContainer: Color(0xFFA7F3D0),
    onSecondaryContainer: Color(0xFF06281C),
    tertiary: Color(0xFFC2530A),
    onTertiary: Color(0xFFFFFFFF),
    tertiaryContainer: Color(0xFFFFE2CE),
    onTertiaryContainer: Color(0xFF3B1A00),
    surface: Color(0xFFEDE7FE),
    onSurface: Color(0xFF1F2430),
    onSurfaceVariant: Color(0xFF5B6274),
    surfaceContainer: Color(0xFFFFFFFF),
    surfaceContainerHigh: Color(0xFFF5F1FF),
    surfaceContainerHighest: Color(0xFFE7DFFB),
    outline: Color(0xFFD6CCF2),
    outlineVariant: Color(0xFFE5DDF8),
    error: Color(0xFFB3261E),
    onError: Color(0xFFFFFFFF),
    cta: Color(0xFFF97316),
    onCta: Color(0xFF1F2430),
    ctaGradient: <Color>[Color(0xFFF97316), Color(0xFFFBBF24)],
    accentGradient: <Color>[Color(0xFF7C4DFF), Color(0xFF22D3EE)],
    heroGradient: <Color>[Color(0xFFC9B6F5), Color(0xFFE8DEFF)],
    accentChips: <Color>[Color(0xFF22D3EE), Color(0xFFFBBF24), Color(0xFFF472B6)],
  );

  /// Pop dark: bg `#17142B`, card `#252044`, text `#F2EFFF`.
  static const SmartPalette _popDark = SmartPalette(
    preset: SmartPreset.pop,
    brightness: Brightness.dark,
    primary: Color(0xFFB39DFF),
    onPrimary: Color(0xFF2A1052),
    primaryContainer: Color(0xFF3B2E6B),
    onPrimaryContainer: Color(0xFFE7DEFF),
    primaryText: Color(0xFFB39DFF),
    secondary: Color(0xFFA7F3D0),
    onSecondary: Color(0xFF1F2430),
    secondaryContainer: Color(0xFF1B4B39),
    onSecondaryContainer: Color(0xFFC8F7E1),
    tertiary: Color(0xFFFFB86B),
    onTertiary: Color(0xFF2A1600),
    tertiaryContainer: Color(0xFF5A3403),
    onTertiaryContainer: Color(0xFFFFDFB8),
    surface: Color(0xFF17142B),
    onSurface: Color(0xFFF2EFFF),
    onSurfaceVariant: Color(0xFFB8AEE0),
    surfaceContainer: Color(0xFF252044),
    surfaceContainerHigh: Color(0xFF2E2854),
    surfaceContainerHighest: Color(0xFF3A3266),
    outline: Color(0xFF4A4270),
    outlineVariant: Color(0xFF332C58),
    error: Color(0xFFFFB4AB),
    onError: Color(0xFF690005),
    cta: Color(0xFFF97316),
    onCta: Color(0xFF1F2430),
    ctaGradient: <Color>[Color(0xFFF97316), Color(0xFFF472B6)],
    accentGradient: <Color>[Color(0xFFB39DFF), Color(0xFF22D3EE)],
    heroGradient: <Color>[Color(0xFF3B2E6B), Color(0xFF252044)],
    accentChips: <Color>[Color(0xFF22D3EE), Color(0xFFFBBF24), Color(0xFFF472B6)],
  );

  /// A Material 3 [ColorScheme] built from this palette.
  ///
  /// `primary` stays the exact spec hex (it is a fill); SurfaceSide text uses
  /// [primaryText], which is the spec hex darkened only when it would otherwise
  /// fail contrast as body text.
  ColorScheme toColorScheme() {
    return ColorScheme.fromSeed(
      seedColor: primary,
      brightness: brightness,
      primary: primary,
      onPrimary: onPrimary,
      primaryContainer: primaryContainer,
      onPrimaryContainer: onPrimaryContainer,
      secondary: secondary,
      onSecondary: onSecondary,
      secondaryContainer: secondaryContainer,
      onSecondaryContainer: onSecondaryContainer,
      tertiary: tertiary,
      onTertiary: onTertiary,
      tertiaryContainer: tertiaryContainer,
      onTertiaryContainer: onTertiaryContainer,
      error: error,
      onError: onError,
      surface: surface,
      onSurface: onSurface,
      onSurfaceVariant: onSurfaceVariant,
      surfaceContainer: surfaceContainer,
      surfaceContainerHigh: surfaceContainerHigh,
      surfaceContainerHighest: surfaceContainerHighest,
      outline: outline,
      outlineVariant: outlineVariant,
    );
  }

  /// Copy with replaced fields — handy in tests and previews.
  SmartPalette copyWith({Color? primary, Color? surface, Color? onSurface}) {
    return SmartPalette(
      preset: preset,
      brightness: brightness,
      primary: primary ?? this.primary,
      onPrimary: onPrimary,
      primaryContainer: primaryContainer,
      onPrimaryContainer: onPrimaryContainer,
      primaryText: primaryText,
      secondary: secondary,
      onSecondary: onSecondary,
      secondaryContainer: secondaryContainer,
      onSecondaryContainer: onSecondaryContainer,
      tertiary: tertiary,
      onTertiary: onTertiary,
      tertiaryContainer: tertiaryContainer,
      onTertiaryContainer: onTertiaryContainer,
      surface: surface ?? this.surface,
      onSurface: onSurface ?? this.onSurface,
      onSurfaceVariant: onSurfaceVariant,
      surfaceContainer: surfaceContainer,
      surfaceContainerHigh: surfaceContainerHigh,
      surfaceContainerHighest: surfaceContainerHighest,
      outline: outline,
      outlineVariant: outlineVariant,
      error: error,
      onError: onError,
      cta: cta,
      onCta: onCta,
      ctaGradient: ctaGradient,
      accentGradient: accentGradient,
      heroGradient: heroGradient,
      accentChips: accentChips,
      glassFill: glassFill,
      glassBorder: glassBorder,
      radialGlow: radialGlow,
      displayFontFallback: displayFontFallback,
    );
  }
}
