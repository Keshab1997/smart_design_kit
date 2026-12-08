// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';

/// The Material 3 type scale, tuned for **Bengali (Bangla) glyphs**.
///
/// ## Why the line heights are generous
///
/// Bengali does not sit inside Latin's vertical footprint. Its scripts use
/// above-baseline matras (ি ী ে ৈ ো ৌ), the reph (র্) stacked above a
/// consonant, and below-baseline descenders (ু ূ ৃ). A leading ratio that looks
/// airy for Latin — Material's own defaults are around 1.27–1.43 — clips or
/// crowds those marks, and `TextStyle.height` is the only lever that widens the
/// line box without changing the glyph size.
///
/// So every role here sets `height` explicitly at **≥ 1.45**, rising to 1.6 for
/// body copy and 1.7 for the two long-form reading roles (`bodyLarge`,
/// `bodyMedium`). Display and headline roles get a slightly tighter 1.45–1.5
/// because at those sizes the marks have room, and loose leading on a 45 px
/// headline reads as broken rather than airy.
///
/// `height` multiplies the *font size*, so the rule holds at every `scale`.
/// Nothing here depends on a bundled font: pass the app's own family through
/// `SmartTheme.fontFamily` and the metrics still apply.
abstract final class SmartType {
  /// Builds the themed [TextTheme].
  ///
  /// [scale] multiplies every role's font size and line height together, for
  /// users who pick a larger text size in-app. Defaults to 1.0; values are
  /// clamped to a sane range so a bad stored preference cannot produce an
  /// unusable UI (`0.8` … `1.6`).
  static TextTheme scale({double scale = 1.0, String? fontFamily}) {
    final double s = scale.clamp(0.8, 1.6);

    TextStyle style(
      double size,
      FontWeight weight,
      double height,
      double letterSpacing,
    ) {
      return TextStyle(
        fontSize: size * s,
        fontWeight: weight,
        height: height,
        letterSpacing: letterSpacing,
        fontFamily: fontFamily,
      );
    }

    return TextTheme(
      // Display — hero numbers, splash copy. Tight leading is fine at size.
      displayLarge: style(57, FontWeight.w400, 1.45, -0.25),
      displayMedium: style(45, FontWeight.w400, 1.45, 0),
      displaySmall: style(36, FontWeight.w400, 1.5, 0),
      // Headline — screen titles and hero bands.
      headlineLarge: style(32, FontWeight.w600, 1.5, 0),
      headlineMedium: style(28, FontWeight.w600, 1.5, 0),
      headlineSmall: style(24, FontWeight.w600, 1.5, 0),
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

  /// The extra-small role used by badge/dense UI. Not part of the Material 3
  /// scale, so it lives here rather than in [scale] — but it keeps the same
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
