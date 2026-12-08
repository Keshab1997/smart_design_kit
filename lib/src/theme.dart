// ignore_for_file: deprecated_member_use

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
///   theme: SmartTheme.light(preset: SmartPreset.ivory),
///   darkTheme: SmartTheme.dark(preset: SmartPreset.midnight),
///   themeMode: ThemeMode.system,
/// );
/// ```
///
/// Everything the widgets read comes from here — [ColorScheme], [TextTheme],
/// shapes and component themes — so a screen styled with `Theme.of(context)` is
/// already on-preset without knowing this package exists.
abstract final class SmartTheme {
  /// A light theme for [preset] (default: [SmartPreset.ivory]).
  ///
  /// [fontFamily] overrides the family for the whole [TextTheme] while keeping
  /// the Bengali-safe metrics — pass the app's own bundled Bengali/Latin font.
  /// Pass [textScale] to honour an in-app text-size preference.
  static ThemeData light({
    SmartPreset preset = SmartPreset.ivory,
    String? fontFamily,
    double textScale = 1.0,
  }) {
    return _build(
      SmartPalette.of(preset, Brightness.light),
      fontFamily: fontFamily,
      textScale: textScale,
    );
  }

  /// A dark theme for [preset] (default: [SmartPreset.midnight]).
  ///
  /// [fontFamily] overrides the family for the whole [TextTheme] while keeping
  /// the Bengali-safe metrics — pass the app's own bundled Bengali/Latin font.
  /// Pass [textScale] to honour an in-app text-size preference.
  static ThemeData dark({
    SmartPreset preset = SmartPreset.midnight,
    String? fontFamily,
    double textScale = 1.0,
  }) {
    return _build(
      SmartPalette.of(preset, Brightness.dark),
      fontFamily: fontFamily,
      textScale: textScale,
    );
  }

  /// The palette for [preset] at [brightness] — for the rare widget that needs
  /// raw token colours (gradients, painters) outside a `Theme` lookup.
  static SmartPalette palette(
    SmartPreset preset, {
    required Brightness brightness,
  }) {
    return SmartPalette.of(preset, brightness);
  }

  // ------------------------------------------------------------------ build
  static ThemeData _build(
    SmartPalette palette, {
    String? fontFamily,
    double textScale = 1.0,
  }) {
    final ColorScheme scheme = palette.toColorScheme();
    final TextTheme text = SmartType.scale(
      scale: textScale,
      fontFamily: fontFamily,
    );
    final bool isLight = palette.brightness == Brightness.light;

    // Text roles read on surface; the onXContainer pairs are used by the
    // widgets that paint their own containers, so let the theme supply the
    // surface-side colours here.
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

    return ThemeData(
      useMaterial3: true,
      brightness: palette.brightness,
      colorScheme: scheme,
      textTheme: themedText,
      fontFamily: fontFamily,
      extensions: <ThemeExtension<dynamic>>[SmartTokens(palette)],
      scaffoldBackgroundColor: palette.surface,
      canvasColor: palette.surface,
      splashFactory: InkSparkle.splashFactory,
      visualDensity: VisualDensity.standard,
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
        shape: const RoundedRectangleBorder(borderRadius: SmartShape.lgRadius),
      ),
      dividerTheme: DividerThemeData(
        color: palette.outlineVariant,
        thickness: 1,
        space: 1,
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: scheme.primary,
          foregroundColor: scheme.onPrimary,
          disabledBackgroundColor: palette.surfaceContainerHighest,
          disabledForegroundColor: palette.onSurfaceVariant,
          textStyle: themedText.labelLarge,
          minimumSize: const Size(64, 48),
          padding: const EdgeInsets.symmetric(horizontal: 20),
          shape: const RoundedRectangleBorder(
            borderRadius: SmartShape.mdRadius,
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: scheme.primary,
          side: BorderSide(color: palette.outline),
          textStyle: themedText.labelLarge,
          minimumSize: const Size(64, 48),
          padding: const EdgeInsets.symmetric(horizontal: 20),
          shape: const RoundedRectangleBorder(
            borderRadius: SmartShape.mdRadius,
          ),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: scheme.primary,
          textStyle: themedText.labelLarge,
          minimumSize: const Size(48, 44),
          shape: const RoundedRectangleBorder(
            borderRadius: SmartShape.mdRadius,
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: palette.surfaceContainerHigh,
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        hintStyle: themedText.bodyMedium?.copyWith(
          color: palette.onSurfaceVariant,
        ),
        labelStyle: themedText.bodyMedium?.copyWith(
          color: palette.onSurfaceVariant,
        ),
        border: OutlineInputBorder(
          borderRadius: SmartShape.mdRadius,
          borderSide: BorderSide(color: palette.outlineVariant),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: SmartShape.mdRadius,
          borderSide: BorderSide(color: palette.outlineVariant),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: SmartShape.mdRadius,
          borderSide: BorderSide(color: scheme.primary, width: 1.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: SmartShape.mdRadius,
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
        side: BorderSide(color: palette.outlineVariant),
        shape: const RoundedRectangleBorder(
          borderRadius: SmartShape.pillRadius,
        ),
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
        shape: const RoundedRectangleBorder(
          borderRadius:
              BorderRadius.vertical(top: Radius.circular(SmartShape.xl)),
        ),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: palette.surfaceContainerHighest,
        surfaceTintColor: Colors.transparent,
        shape: const RoundedRectangleBorder(
          borderRadius: SmartShape.xlRadius,
        ),
        titleTextStyle: themedText.headlineSmall,
        contentTextStyle: themedText.bodyMedium,
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: isLight ? palette.onSurface : palette.surfaceContainerHighest,
        contentTextStyle: themedText.bodyMedium?.copyWith(
          color: isLight ? palette.surface : palette.onSurface,
        ),
        behavior: SnackBarBehavior.floating,
        shape: const RoundedRectangleBorder(
          borderRadius: SmartShape.mdRadius,
        ),
      ),
      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: scheme.primary,
        linearTrackColor: palette.surfaceContainerHighest,
        circularTrackColor: palette.surfaceContainerHighest,
      ),
    );
  }
}
