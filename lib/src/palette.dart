// The kit supports Flutter 3.22 – 3.50; `package:material_ui` only exists at
// the top of that range, so the classic entry point is the compatible one.
// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';

import 'preset.dart';

/// An immutable, fully specified colour palette for one preset at one
/// brightness.
///
/// Every field is a real design decision, not a derived tint: the kit chooses
/// all of them per preset so the result reads as a designed identity instead of
/// a seed colour run through Material's tonal-palette maths. All paired
/// foreground/background fields (`primary`/`onPrimary`, …) are tested at
/// **≥ 4.5:1** contrast in `test/palette_contrast_test.dart`.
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
    required this.heroGradient,
  });

  /// The preset this palette belongs to.
  final SmartPreset preset;

  /// The brightness this palette was built for.
  final Brightness brightness;

  /// Brand / primary action colour.
  final Color primary;

  /// Text and icons drawn on [primary].
  final Color onPrimary;

  /// Softer brand surface — chips, selected rows, tonal buttons.
  final Color primaryContainer;

  /// Text and icons drawn on [primaryContainer].
  final Color onPrimaryContainer;

  /// Secondary accent (charts, secondary actions, "success"-ish tone).
  final Color secondary;

  /// Text and icons drawn on [secondary].
  final Color onSecondary;

  /// Tinted surface for [secondary].
  final Color secondaryContainer;

  /// Text and icons drawn on [secondaryContainer].
  final Color onSecondaryContainer;

  /// Tertiary accent — the expressive colour of the preset.
  final Color tertiary;

  /// Text and icons drawn on [tertiary].
  final Color onTertiary;

  /// Tinted surface for [tertiary].
  final Color tertiaryContainer;

  /// Text and icons drawn on [tertiaryContainer].
  final Color onTertiaryContainer;

  /// Page background.
  final Color surface;

  /// Primary body text colour.
  final Color onSurface;

  /// Secondary text, captions, labels.
  final Color onSurfaceVariant;

  /// Low-emphasis raised surface (cards, sheets).
  final Color surfaceContainer;

  /// Mid-emphasis raised surface (nested cards, popovers).
  final Color surfaceContainerHigh;

  /// Highest-emphasis raised surface (dialogs, snackbars).
  final Color surfaceContainerHighest;

  /// Borders, dividers that need to be seen.
  final Color outline;

  /// Hairlines and decorative dividers.
  final Color outlineVariant;

  /// Destructive / validation colour.
  final Color error;

  /// Text and icons drawn on [error].
  final Color onError;

  /// Two-stop gradient used by `SmartHeroHeader`, ordered start → end.
  final List<Color> heroGradient;

  /// The palette for [preset] at [brightness].
  ///
  /// This is the low-level entry point; `SmartTheme.palette` wraps it, and
  /// `SmartTheme.light` / `SmartTheme.dark` turn it into a [ThemeData].
  static SmartPalette of(SmartPreset preset, Brightness brightness) {
    final bool isDark = brightness == Brightness.dark;
    return switch (preset) {
      SmartPreset.ivory => isDark ? _ivoryDark : _ivoryLight,
      SmartPreset.bengal => isDark ? _bengalDark : _bengalLight,
      SmartPreset.midnight => isDark ? _midnightDark : _midnightLight,
      SmartPreset.vibrant => isDark ? _vibrantDark : _vibrantLight,
    };
  }

  // ---------------------------------------------------------------- ivory
  /// Warm cream, ink text, deep terracotta and forest green.
  static const SmartPalette _ivoryLight = SmartPalette(
    preset: SmartPreset.ivory,
    brightness: Brightness.light,
    primary: Color(0xFF9E3B26),
    onPrimary: Color(0xFFFFFFFF),
    primaryContainer: Color(0xFFFFDBCF),
    onPrimaryContainer: Color(0xFF3B0A00),
    secondary: Color(0xFF2F6B4F),
    onSecondary: Color(0xFFFFFFFF),
    secondaryContainer: Color(0xFFD3EBD9),
    onSecondaryContainer: Color(0xFF04210F),
    tertiary: Color(0xFF7A4E1E),
    onTertiary: Color(0xFFFFFFFF),
    tertiaryContainer: Color(0xFFF6E0C2),
    onTertiaryContainer: Color(0xFF2A1700),
    surface: Color(0xFFFBF5EC),
    onSurface: Color(0xFF221D17),
    onSurfaceVariant: Color(0xFF5D5346),
    surfaceContainer: Color(0xFFFFFBF5),
    surfaceContainerHigh: Color(0xFFF3EADC),
    surfaceContainerHighest: Color(0xFFEDE2D1),
    outline: Color(0xFF857465),
    outlineVariant: Color(0xFFDECFC0),
    error: Color(0xFFA3221B),
    onError: Color(0xFFFFFFFF),
    heroGradient: <Color>[Color(0xFF9E3B26), Color(0xFF2F6B4F)],
  );

  /// Warm cream, lifted terracotta and sage on an espresso ink background.
  static const SmartPalette _ivoryDark = SmartPalette(
    preset: SmartPreset.ivory,
    brightness: Brightness.dark,
    primary: Color(0xFFFFB4A0),
    onPrimary: Color(0xFF5C1600),
    primaryContainer: Color(0xFF7C2715),
    onPrimaryContainer: Color(0xFFFFDBCF),
    secondary: Color(0xFF9ED3B4),
    onSecondary: Color(0xFF003820),
    secondaryContainer: Color(0xFF1B4B33),
    onSecondaryContainer: Color(0xFFBAEFCF),
    tertiary: Color(0xFFE9C07A),
    onTertiary: Color(0xFF442A00),
    tertiaryContainer: Color(0xFF5F3F0A),
    onTertiaryContainer: Color(0xFFFFDFA8),
    surface: Color(0xFF16120E),
    onSurface: Color(0xFFE9E1D7),
    onSurfaceVariant: Color(0xFFC9BCAC),
    surfaceContainer: Color(0xFF1E1915),
    surfaceContainerHigh: Color(0xFF29231D),
    surfaceContainerHighest: Color(0xFF342E27),
    outline: Color(0xFF9A8B79),
    outlineVariant: Color(0xFF4C4338),
    error: Color(0xFFFFB4AB),
    onError: Color(0xFF690005),
    heroGradient: <Color>[Color(0xFF7C2715), Color(0xFF1B4B33)],
  );

  // --------------------------------------------------------------- bengal
  /// Deep green with gold — the cultural, festive identity.
  static const SmartPalette _bengalLight = SmartPalette(
    preset: SmartPreset.bengal,
    brightness: Brightness.light,
    primary: Color(0xFF0F5132),
    onPrimary: Color(0xFFFFFFFF),
    primaryContainer: Color(0xFFD5E8D9),
    onPrimaryContainer: Color(0xFF002110),
    secondary: Color(0xFF8C6D1F),
    onSecondary: Color(0xFFFFFFFF),
    secondaryContainer: Color(0xFFF8E7B4),
    onSecondaryContainer: Color(0xFF241A00),
    tertiary: Color(0xFF7D2E2E),
    onTertiary: Color(0xFFFFFFFF),
    tertiaryContainer: Color(0xFFFFDAD6),
    onTertiaryContainer: Color(0xFF2F0505),
    surface: Color(0xFFFBF8F0),
    onSurface: Color(0xFF1B1C17),
    onSurfaceVariant: Color(0xFF52544A),
    surfaceContainer: Color(0xFFFFFCF4),
    surfaceContainerHigh: Color(0xFFF2EFE3),
    surfaceContainerHighest: Color(0xFFECE9DC),
    outline: Color(0xFF767868),
    outlineVariant: Color(0xFFCFD0BD),
    error: Color(0xFFA02F26),
    onError: Color(0xFFFFFFFF),
    heroGradient: <Color>[Color(0xFF0F5132), Color(0xFF8C6D1F)],
  );

  /// Lifted jade and gold on a near-black forest background.
  static const SmartPalette _bengalDark = SmartPalette(
    preset: SmartPreset.bengal,
    brightness: Brightness.dark,
    primary: Color(0xFF8FD3A8),
    onPrimary: Color(0xFF00391D),
    primaryContainer: Color(0xFF0C3D24),
    onPrimaryContainer: Color(0xFFA9F0C2),
    secondary: Color(0xFFE8C87A),
    onSecondary: Color(0xFF3F2E00),
    secondaryContainer: Color(0xFF574400),
    onSecondaryContainer: Color(0xFFFFE7A8),
    tertiary: Color(0xFFF0B4B0),
    onTertiary: Color(0xFF4E1515),
    tertiaryContainer: Color(0xFF6B1F1F),
    onTertiaryContainer: Color(0xFFFFDAD6),
    surface: Color(0xFF0E1512),
    onSurface: Color(0xFFDEE5DF),
    onSurfaceVariant: Color(0xFFBFC9BF),
    surfaceContainer: Color(0xFF151D19),
    surfaceContainerHigh: Color(0xFF1F2823),
    surfaceContainerHighest: Color(0xFF2A332E),
    outline: Color(0xFF89948B),
    outlineVariant: Color(0xFF3F4944),
    error: Color(0xFFFFB4AB),
    onError: Color(0xFF690005),
    heroGradient: <Color>[Color(0xFF0C3D24), Color(0xFF574400)],
  );

  // ------------------------------------------------------------- midnight
  /// Blue-black with electric cyan and violet — the modern dashboard identity.
  static const SmartPalette _midnightLight = SmartPalette(
    preset: SmartPreset.midnight,
    brightness: Brightness.light,
    primary: Color(0xFF4A4FC4),
    onPrimary: Color(0xFFFFFFFF),
    primaryContainer: Color(0xFFE0E0FF),
    onPrimaryContainer: Color(0xFF121458),
    secondary: Color(0xFF00707D),
    onSecondary: Color(0xFFFFFFFF),
    secondaryContainer: Color(0xFFC3F0F7),
    onSecondaryContainer: Color(0xFF002B31),
    tertiary: Color(0xFF8B3FB8),
    onTertiary: Color(0xFFFFFFFF),
    tertiaryContainer: Color(0xFFF3D9FF),
    onTertiaryContainer: Color(0xFF2F0046),
    surface: Color(0xFFF7F7FC),
    onSurface: Color(0xFF191C2B),
    onSurfaceVariant: Color(0xFF4B4F63),
    surfaceContainer: Color(0xFFFFFBFF),
    surfaceContainerHigh: Color(0xFFEEEFF7),
    surfaceContainerHighest: Color(0xFFE7E7F1),
    outline: Color(0xFF757A8E),
    outlineVariant: Color(0xFFCFD0DE),
    error: Color(0xFFB3261E),
    onError: Color(0xFFFFFFFF),
    heroGradient: <Color>[Color(0xFF4A4FC4), Color(0xFF00707D)],
  );

  /// Electric cyan and violet on blue-black — the default dark theme.
  static const SmartPalette _midnightDark = SmartPalette(
    preset: SmartPreset.midnight,
    brightness: Brightness.dark,
    primary: Color(0xFF7DE2F0),
    onPrimary: Color(0xFF00363D),
    primaryContainer: Color(0xFF0B4A55),
    onPrimaryContainer: Color(0xFF9CF0FC),
    secondary: Color(0xFFC9B6FF),
    onSecondary: Color(0xFF2C1A5C),
    secondaryContainer: Color(0xFF3B2B6E),
    onSecondaryContainer: Color(0xFFE7DEFF),
    tertiary: Color(0xFFFFB0D8),
    onTertiary: Color(0xFF4E1233),
    tertiaryContainer: Color(0xFF6B2050),
    onTertiaryContainer: Color(0xFFFFD8EC),
    surface: Color(0xFF0B0E17),
    onSurface: Color(0xFFE3E5F0),
    onSurfaceVariant: Color(0xFFB9BDD1),
    surfaceContainer: Color(0xFF12161F),
    surfaceContainerHigh: Color(0xFF1B2029),
    surfaceContainerHighest: Color(0xFF262B36),
    outline: Color(0xFF868CA1),
    outlineVariant: Color(0xFF3F4453),
    error: Color(0xFFFFB4AB),
    onError: Color(0xFF690005),
    heroGradient: <Color>[Color(0xFF0B4A55), Color(0xFF3B2B6E)],
  );

  // -------------------------------------------------------------- vibrant
  /// Magenta and burnt orange — high energy for quiz, games and edtech.
  static const SmartPalette _vibrantLight = SmartPalette(
    preset: SmartPreset.vibrant,
    brightness: Brightness.light,
    primary: Color(0xFFB0126B),
    onPrimary: Color(0xFFFFFFFF),
    primaryContainer: Color(0xFFFFD9E6),
    onPrimaryContainer: Color(0xFF3E0021),
    secondary: Color(0xFFA03A00),
    onSecondary: Color(0xFFFFFFFF),
    secondaryContainer: Color(0xFFFFDBCB),
    onSecondaryContainer: Color(0xFF341100),
    tertiary: Color(0xFF4B2E9E),
    onTertiary: Color(0xFFFFFFFF),
    tertiaryContainer: Color(0xFFE6DEFF),
    onTertiaryContainer: Color(0xFF14005C),
    surface: Color(0xFFFFF8F6),
    onSurface: Color(0xFF231A1C),
    onSurfaceVariant: Color(0xFF574148),
    surfaceContainer: Color(0xFFFFFBFF),
    surfaceContainerHigh: Color(0xFFF8EBEE),
    surfaceContainerHighest: Color(0xFFF2E4E7),
    outline: Color(0xFF897179),
    outlineVariant: Color(0xFFDBC3CA),
    error: Color(0xFFB3251C),
    onError: Color(0xFFFFFFFF),
    heroGradient: <Color>[Color(0xFFB0126B), Color(0xFFA03A00)],
  );

  /// Neon rose and apricot on a deep plum background.
  static const SmartPalette _vibrantDark = SmartPalette(
    preset: SmartPreset.vibrant,
    brightness: Brightness.dark,
    primary: Color(0xFFFFB0CE),
    onPrimary: Color(0xFF5F0036),
    primaryContainer: Color(0xFF8A004F),
    onPrimaryContainer: Color(0xFFFFD9E6),
    secondary: Color(0xFFFFB68F),
    onSecondary: Color(0xFF541E00),
    secondaryContainer: Color(0xFF7A3000),
    onSecondaryContainer: Color(0xFFFFDBCB),
    tertiary: Color(0xFFC9BEFF),
    onTertiary: Color(0xFF2E1A6B),
    tertiaryContainer: Color(0xFF43309B),
    onTertiaryContainer: Color(0xFFE6DEFF),
    surface: Color(0xFF160D11),
    onSurface: Color(0xFFF2DDE3),
    onSurfaceVariant: Color(0xFFD6BFC6),
    surfaceContainer: Color(0xFF1F1418),
    surfaceContainerHigh: Color(0xFF2A1D22),
    surfaceContainerHighest: Color(0xFF36282D),
    outline: Color(0xFFA98D95),
    outlineVariant: Color(0xFF574148),
    error: Color(0xFFFFB4AB),
    onError: Color(0xFF690005),
    heroGradient: <Color>[Color(0xFF8A004F), Color(0xFF7A3000)],
  );

  /// A Material 3 [ColorScheme] built from this palette.
  ///
  /// Uses `ColorScheme.fromSeed` with **every** role overridden: the seed only
  /// supplies the roles this kit does not specify (fixed/dim variants), while
  /// the curated tokens above win everywhere else.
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

  /// Copy with a replaced field — handy in tests and previews.
  SmartPalette copyWith({Color? primary, Color? surface, Color? onSurface}) {
    return SmartPalette(
      preset: preset,
      brightness: brightness,
      primary: primary ?? this.primary,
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
      heroGradient: heroGradient,
    );
  }
}
