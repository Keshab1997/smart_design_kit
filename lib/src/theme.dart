// ignore_for_file: deprecated_member_use
// See CHANGELOG "Compatibility".

import 'package:flutter/material.dart';

import 'palette.dart';
import 'preset.dart';
import 'shape.dart';
import 'tokens.dart';
import 'type.dart';

/// The single entry point: turn a [SmartPreset] into a Material 3 [ThemeData].
///
/// ```dart
/// MaterialApp(
///   theme: SmartTheme.light(),                    // azure
///   darkTheme: SmartTheme.dark(),                 // noir
///   themeMode: ThemeMode.system,
/// );
/// ```
///
/// Everything the widgets read comes from here — [ColorScheme], [TextTheme],
/// per-preset shape character and the component themes — so a screen styled
/// with `Theme.of(context)` is already on-preset without knowing this package
/// exists.
abstract final class SmartTheme {
  /// A light theme for [preset] (default: [SmartPreset.azure]).
  ///
  /// [fontFamily] overrides the family for the whole [TextTheme] while keeping
  /// the Bengali-safe metrics — pass the app's own bundled Bengali/Latin font.
  /// When it is null, `leaf` falls back to its serif display chain.
  ///
  /// [textScale] honours an in-app text-size preference (clamped 0.8–1.6).
  static ThemeData light({
    SmartPreset preset = SmartPreset.azure,
    String? fontFamily,
    double textScale = 1.0,
  }) {
    return _build(
      SmartPalette.of(preset, Brightness.light),
      fontFamily: fontFamily,
      textScale: textScale,
    );
  }

  /// A dark theme for [preset] (default: [SmartPreset.noir]).
  ///
  /// [fontFamily] overrides the family for the whole [TextTheme] while keeping
  /// the Bengali-safe metrics. [textScale] is clamped 0.8–1.6.
  static ThemeData dark({
    SmartPreset preset = SmartPreset.noir,
    String? fontFamily,
    double textScale = 1.0,
  }) {
    return _build(
      SmartPalette.of(preset, Brightness.dark),
      fontFamily: fontFamily,
      textScale: textScale,
    );
  }

  /// The palette for [preset] at [brightness] — for widgets and painters that
  /// need raw tokens (gradients, glass fills) outside a `Theme` lookup.
  static SmartPalette palette(
    SmartPreset preset, {
    required Brightness brightness,
  }) {
    return SmartPalette.of(preset, brightness);
  }

  /// The shape character for [preset].
  static SmartShapeForPreset shape(SmartPreset preset) =>
      SmartShapeForPreset.of(preset);

  // ------------------------------------------------------------------ build
  static ThemeData _build(
    SmartPalette palette, {
    String? fontFamily,
    double textScale = 1.0,
  }) {
    final ColorScheme scheme = palette.toColorScheme();
    final SmartShapeForPreset radii = SmartShapeForPreset.of(palette.preset);
    final FontWeight displayWeight = switch (palette.preset) {
      SmartPreset.azure => FontWeight.w800,
      SmartPreset.noir => FontWeight.w700,
      SmartPreset.pop => FontWeight.w800,
      SmartPreset.leaf => FontWeight.w700,
    };
    final TextTheme text = SmartType.scale(
      scale: textScale,
      fontFamily: fontFamily,
      displayFontFallback: palette.displayFontFallback,
      displayWeight: displayWeight,
    );

    // Text roles read on surface; the onXContainer pairs are used by widgets
    // that paint their own containers, so the theme supplies surface-side
    // colours here.
    final TextTheme themedText = text.copyWith(
      displayLarge: text.displayLarge?.copyWith(color: palette.onSurface),
      displayMedium: text.displayMedium?.copyWith(color: palette.onSurface),
      displaySmall: text.displaySmall?.copyWith(color: palette.onSurface),
      headlineLarge: text.headlineLarge?.copyWith(color: palette.onSurface),
      headlineMedium: text.headlineMedium?.copyWith(color: palette.onSurface),
      headlineSmall: text.headlineSmall?.copyWith(color: palette.onSurface),
      titleLarge: text.titleLarge?.copyWith(color: palette.onSurface),
      titleMedium: text.titleMedium?.copyWith(color: palette.onSurface),
      titleSmall: text.titleSmall?.copyWith(color: palette.onSurface),
      bodyLarge: text.bodyLarge?.copyWith(color: palette.onSurface),
      bodyMedium: text.bodyMedium?.copyWith(color: palette.onSurface),
      bodySmall: text.bodySmall?.copyWith(color: palette.onSurfaceVariant),
      labelLarge: text.labelLarge?.copyWith(color: palette.onSurface),
      labelMedium: text.labelMedium?.copyWith(color: palette.onSurfaceVariant),
      labelSmall: text.labelSmall?.copyWith(color: palette.onSurfaceVariant),
    );

    final bool isLight = palette.brightness == Brightness.light;
    // `noir` light spec uses the *same accents* as dark: cyan→blue CTA with
    // navy ink on top. Other presets use primary as the button fill.
    final bool gradientCta = palette.preset == SmartPreset.noir;
    final ButtonStyle filledStyle = FilledButton.styleFrom(
      backgroundColor: gradientCta ? palette.cta : scheme.primary,
      foregroundColor: gradientCta ? palette.onCta : scheme.onPrimary,
      disabledBackgroundColor: palette.surfaceContainerHighest,
      disabledForegroundColor: palette.onSurfaceVariant,
      textStyle: themedText.labelLarge,
      minimumSize: const Size(64, 48),
      padding: const EdgeInsets.symmetric(horizontal: 20),
      shape: RoundedRectangleBorder(borderRadius: radii.buttonRadius),
    );

    return ThemeData(
      useMaterial3: true,
      brightness: palette.brightness,
      colorScheme: scheme,
      textTheme: themedText,
      fontFamily: fontFamily,
      scaffoldBackgroundColor: palette.surface,
      canvasColor: palette.surface,
      splashFactory: InkSparkle.splashFactory,
      visualDensity: VisualDensity.standard,
      extensions: <ThemeExtension<dynamic>>[SmartTokens(palette)],
      appBarTheme: AppBarTheme(
        backgroundColor: palette.surface,
        foregroundColor: palette.onSurface,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0.5,
        centerTitle: false,
        titleTextStyle: themedText.titleLarge,
      ),
      cardTheme: CardThemeData(
        color: palette.surfaceContainer,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(borderRadius: radii.cardRadius),
      ),
      dividerTheme: DividerThemeData(
        color: palette.outline,
        thickness: 1,
        space: 1,
      ),
      filledButtonTheme: FilledButtonThemeData(style: filledStyle),
      elevatedButtonTheme: ElevatedButtonThemeData(style: filledStyle),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: palette.primaryText,
          side: BorderSide(color: palette.outline),
          textStyle: themedText.labelLarge,
          minimumSize: const Size(64, 48),
          padding: const EdgeInsets.symmetric(horizontal: 20),
          shape: RoundedRectangleBorder(borderRadius: radii.buttonRadius),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: palette.primaryText,
          textStyle: themedText.labelLarge,
          minimumSize: const Size(48, 44),
          shape: RoundedRectangleBorder(borderRadius: radii.buttonRadius),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: palette.surfaceContainer,
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        hintStyle: themedText.bodyMedium?.copyWith(
          color: palette.onSurfaceVariant,
        ),
        labelStyle: themedText.bodyMedium?.copyWith(
          color: palette.onSurfaceVariant,
        ),
        border: OutlineInputBorder(
          borderRadius: radii.fieldRadius,
          borderSide: BorderSide(color: palette.outline),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: radii.fieldRadius,
          borderSide: BorderSide(color: palette.outline),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: radii.fieldRadius,
          borderSide: BorderSide(color: scheme.primary, width: 1.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: radii.fieldRadius,
          borderSide: BorderSide(color: scheme.error),
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: palette.surfaceContainerHigh,
        selectedColor: palette.primaryContainer,
        labelStyle: themedText.labelMedium?.copyWith(
          color: palette.onSurface,
        ),
        secondaryLabelStyle: themedText.labelMedium?.copyWith(
          color: palette.onPrimaryContainer,
        ),
        side: BorderSide(color: palette.outline),
        shape: const RoundedRectangleBorder(borderRadius: SmartShape.pillRadius),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: palette.surfaceContainer,
        indicatorColor: palette.primaryContainer,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        labelTextStyle: WidgetStatePropertyAll<TextStyle?>(
          themedText.labelMedium,
        ),
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: palette.surfaceContainer,
        surfaceTintColor: Colors.transparent,
        showDragHandle: true,
        shape: RoundedRectangleBorder(
          borderRadius:
              BorderRadius.vertical(top: Radius.circular(radii.sheet)),
        ),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: palette.surfaceContainerHighest,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(borderRadius: radii.sheetRadius),
        titleTextStyle: themedText.headlineSmall,
        contentTextStyle: themedText.bodyMedium,
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor:
            isLight ? palette.onSurface : palette.surfaceContainerHighest,
        contentTextStyle: themedText.bodyMedium?.copyWith(
          color: isLight ? palette.surface : palette.onSurface,
        ),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: radii.cardRadius),
      ),
      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: scheme.primary,
        linearTrackColor: palette.surfaceContainerHighest,
        circularTrackColor: palette.surfaceContainerHighest,
      ),
      listTileTheme: ListTileThemeData(
        // Spec: list rows are a tinted circular icon + title/subtitle + chevron.
        iconColor: palette.primaryText,
        textColor: palette.onSurface,
        shape: RoundedRectangleBorder(borderRadius: radii.cardRadius),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      ),
    );
  }
}
