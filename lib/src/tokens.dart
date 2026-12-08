// ignore_for_file: deprecated_member_use
// See CHANGELOG "Compatibility".

import 'package:flutter/material.dart';

import 'palette.dart';
import 'preset.dart';

/// Carries the fully resolved [SmartPalette] on the [ThemeData].
///
/// Widgets need raw tokens (hero gradients, glass fills, radial glows) that a
/// [ColorScheme] cannot express. A `ThemeExtension` is the supported way to
/// carry them through `Theme.of(context)` — and unlike re-deriving a palette
/// from a preset enum, it survives `Theme` copying and `darkTheme` switching.
@immutable
class SmartTokens extends ThemeExtension<SmartTokens> {
  /// Wraps [palette] for the theme.
  const SmartTokens(this.palette);

  /// The palette this theme was built from.
  final SmartPalette palette;

  /// The tokens for [context].
  ///
  /// Falls back to [SmartThemeDefaults.presetForBrightness] when the app is not
  /// using `SmartTheme`, so a signature widget dropped into a plain
  /// `MaterialApp` still renders instead of throwing.
  static SmartPalette of(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final SmartPalette? tokens = theme.extension<SmartTokens>()?.palette;
    if (tokens != null) {
      return tokens;
    }
    final Brightness brightness = theme.brightness;
    return SmartPalette.of(
      SmartThemeDefaults.presetForBrightness(brightness),
      brightness,
    );
  }

  @override
  SmartTokens copyWith({SmartPalette? palette}) =>
      SmartTokens(palette ?? this.palette);

  @override
  SmartTokens lerp(ThemeExtension<SmartTokens>? other, double t) {
    if (other is! SmartTokens) {
      return this;
    }
    return t < 0.5 ? this : other;
  }
}

/// Package-wide defaults, kept in one place so `SmartTheme` and the widgets
/// cannot disagree about which preset is the fallback.
abstract final class SmartThemeDefaults {
  /// Default light preset — spec: azure.
  static const SmartPreset lightPreset = SmartPreset.azure;

  /// Default dark preset — spec: noir.
  static const SmartPreset darkPreset = SmartPreset.noir;

  /// The default preset for [brightness].
  static SmartPreset presetForBrightness(Brightness brightness) =>
      brightness == Brightness.dark ? darkPreset : lightPreset;
}
