// ignore_for_file: deprecated_member_use
// See CHANGELOG "Compatibility".

import 'package:flutter/material.dart';

/// The Material 3 type scale, tuned for **Bengali (Bangla) glyphs** and for the
/// presets' headline character.
///
/// ## Why the line heights are generous
///
/// Bengali does not sit inside Latin's vertical footprint. Its scripts use
/// above-baseline matras (ি ী ে ৈ ো ৌ), the reph (র্) stacked above a
/// consonant, and below-baseline descenders (ু ূ ৃ). A leading ratio that looks
/// airy for Latin — Material's defaults are around 1.27–1.43 — clips or crowds
/// those marks, and `TextStyle.height` is the only lever that widens the line
/// box without changing glyph size.
///
/// So every role here sets `height` explicitly at **≥ 1.45**, rising to 1.6–1.7
/// for body copy, and 1.7 for the two long-form reading roles (`bodyLarge`,
/// `bodyMedium`). Display and headline roles get **[headlineHeight]** — 1.15 by
/// default, which is the tight editorial leading the specs ask for (Finpay
/// "headlines w800, height 1.15, letterSpacing −0.5"). That is safe because
/// those roles are ≥ 24 px: at that size the matras have vertical room even in
/// a 1.15 line box, and the widget-level guarantee is that nothing smaller than
/// a headline ever drops below 1.45.
///
/// Nothing here depends on a bundled font: pass the app's own family through
/// `fontFamily` and the metrics still apply. Presets may declare a
/// `displayFontFallback` (leaf = Cashpol's serif) which is applied to display
/// roles only when the caller supplied no `fontFamily`.
abstract final class SmartType {
  /// Tight editorial line height for display/headline roles (spec: 1.15).
  static const double headlineHeight = 1.15;

  /// Builds the themed [TextTheme].
  ///
  /// [scale] multiplies every role's font size and line height together, for
  /// users who pick a larger text size in-app. Defaults to 1.0; clamped to
  /// `0.8 … 1.6` so a bad stored preference cannot produce an unusable UI.
  ///
  /// [fontFamily] wins for every role. When it is null, [displayFontFallback]
  /// (if any) is set as `fontFamilyFallback` on the display and headline roles.
  ///
  /// [displayWeight] is the headline weight character: 800 for `azure` (Finpay
  /// "w800"), 700 for `noir` (Unify) and `pop` (700–800); the title roles stay
  /// at 600 everywhere.
  static TextTheme scale({
    double scale = 1.0,
    String? fontFamily,
    List<String> displayFontFallback = const <String>[],
    FontWeight displayWeight = FontWeight.w800,
  }) {
    final double s = scale.clamp(0.8, 1.6);
    final List<String> fallback =
        fontFamily == null ? displayFontFallback : const <String>[];

    TextStyle style(
      double size,
      FontWeight weight,
      double height,
      double letterSpacing, {
      bool display = false,
    }) {
      return TextStyle(
        fontSize: size * s,
        fontWeight: weight,
        height: height,
        letterSpacing: letterSpacing,
        fontFamily: fontFamily,
        fontFamilyFallback: display && fallback.isNotEmpty ? fallback : null,
      );
    }

    return TextTheme(
      // Display — hero numbers, splash copy. Spec: w800, height 1.15, ls −0.5.
      displayLarge: style(57, displayWeight, headlineHeight, -0.5, display: true),
      displayMedium:
          style(45, displayWeight, headlineHeight, -0.5, display: true),
      displaySmall:
          style(36, displayWeight, headlineHeight, -0.5, display: true),
      // Headline — screen titles and hero bands. Same tight editorial leading.
      headlineLarge:
          style(32, displayWeight, headlineHeight, -0.5, display: true),
      headlineMedium:
          style(28, displayWeight, headlineHeight, -0.4, display: true),
      headlineSmall:
          style(24, displayWeight, headlineHeight, -0.3, display: true),
      // Title — cards, dialogs, section headers.
      titleLarge: style(22, FontWeight.w600, 1.5, 0),
      titleMedium: style(16, FontWeight.w600, 1.55, 0.15),
      titleSmall: style(14, FontWeight.w600, 1.55, 0.1),
      // Body — the reading roles. Extra air for matras and descenders.
      bodyLarge: style(16, FontWeight.w400, 1.7, 0.5),
      bodyMedium: style(14, FontWeight.w400, 1.7, 0.25),
      bodySmall: style(12, FontWeight.w400, 1.6, 0.4),
      // Label — buttons, chips, tab bars. Never the smallest type on screen.
      labelLarge: style(14, FontWeight.w600, 1.5, 0.1),
      labelMedium: style(12, FontWeight.w600, 1.5, 0.5),
      labelSmall: style(11, FontWeight.w600, 1.45, 0.5),
    );
  }

  /// The extra-small role used by badges and dense UI. Not part of the Material
  /// 3 scale, so it lives here rather than in [scale] — but it keeps the same
  /// Bengali-safe leading and is exposed so widgets do not invent a size.
  static TextStyle caption({double scale = 1.0, String? fontFamily}) {
    final double s = scale.clamp(0.8, 1.6);
    return TextStyle(
      fontSize: 10 * s,
      fontWeight: FontWeight.w600,
      height: 1.45,
      letterSpacing: 0.4,
      fontFamily: fontFamily,
    );
  }
}
