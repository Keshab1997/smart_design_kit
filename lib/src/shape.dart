// ignore_for_file: deprecated_member_use
// See CHANGELOG "Compatibility".

import 'package:flutter/material.dart';

import 'preset.dart';

/// Corner-radius tokens and ready-made [ShapeBorder]s.
///
/// The four presets are not identical here — shape carries identity as much as
/// colour does (Finpay's 16 / 12 / pill, Leafora's 24 glass, Unify's 14–18,
/// Pop's 20). [SmartShape] is the package's neutral scale; [SmartShapeForPreset]
/// is what each preset actually reserves, and the theme wires those values into
/// the component themes.
abstract final class SmartShape {
  /// Extra-small radius: 8. Chips, badges, small avatars.
  static const double sm = 8;

  /// Medium radius: 12. Default field radius (spec `azure` field 12).
  static const double md = 12;

  /// Large radius: 16. Default card radius (spec `azure` card 16).
  static const double lg = 16;

  /// Extra-large radius: 24. Hero bands, sheets, `leaf` glass cards.
  static const double xl = 24;

  /// Pill radius — `azure` buttons are pill / full-width (spec `28`).
  static const double pill = 28;

  /// `sm` as a [BorderRadius].
  static const BorderRadius smRadius = BorderRadius.all(Radius.circular(sm));

  /// `md` as a [BorderRadius].
  static const BorderRadius mdRadius = BorderRadius.all(Radius.circular(md));

  /// `lg` as a [BorderRadius].
  static const BorderRadius lgRadius = BorderRadius.all(Radius.circular(lg));

  /// `xl` as a [BorderRadius].
  static const BorderRadius xlRadius = BorderRadius.all(Radius.circular(xl));

  /// Fully rounded (pill) border radius.
  static const BorderRadius pillRadius = BorderRadius.all(Radius.circular(999));

  /// Card outline — large radius, no side.
  static const ShapeBorder card = RoundedRectangleBorder(borderRadius: lgRadius);

  /// Button outline — pill, no side (spec: the `azure` CTA is a full-width
  /// pill). Presets that use a rectangular button get their own border from
  /// [SmartShapeForPreset].
  static const ShapeBorder button =
      RoundedRectangleBorder(borderRadius: pillRadius);

  /// Input outline — medium radius (spec `azure` field 12).
  static const ShapeBorder input =
      RoundedRectangleBorder(borderRadius: mdRadius);

  /// Dialog / sheet outline — extra-large radius.
  static const ShapeBorder dialog =
      RoundedRectangleBorder(borderRadius: xlRadius);
}

/// Per-preset radius character, so a preset's shape identity is data rather
/// than a hardcoded literal inside a widget.
@immutable
class SmartShapeForPreset {
  /// Creates a radius set.
  const SmartShapeForPreset({
    required this.card,
    required this.field,
    required this.button,
    required this.sheet,
    required this.isPillButton,
  });

  /// Card / tile radius.
  final double card;

  /// Text-field radius.
  final double field;

  /// Button radius, ignored when [isPillButton] is true.
  final double button;

  /// Sheet / dialog radius.
  final double sheet;

  /// When true the button is a full pill regardless of [button].
  final bool isPillButton;

  /// Card radius as a [BorderRadius].
  BorderRadius get cardRadius => BorderRadius.circular(card);

  /// Field radius as a [BorderRadius].
  BorderRadius get fieldRadius => BorderRadius.circular(field);

  /// Button radius as a [BorderRadius] (pill when [isPillButton]).
  BorderRadius get buttonRadius =>
      isPillButton ? const BorderRadius.all(Radius.circular(999))
          : BorderRadius.circular(button);

  /// Sheet radius as a [BorderRadius].
  BorderRadius get sheetRadius => BorderRadius.circular(sheet);

  /// The card [ShapeBorder].
  ShapeBorder get cardBorder =>
      RoundedRectangleBorder(borderRadius: cardRadius);

  /// The button [ShapeBorder].
  ShapeBorder get buttonBorder =>
      RoundedRectangleBorder(borderRadius: buttonRadius);

  /// The input [ShapeBorder].
  ShapeBorder get fieldBorder =>
      RoundedRectangleBorder(borderRadius: fieldRadius);

  /// The sheet [ShapeBorder].
  ShapeBorder get sheetBorder =>
      RoundedRectangleBorder(borderRadius: sheetRadius);

  /// The radius character for [preset]:
  ///
  /// * `azure` — card 16, field 12, pill button (Finpay).
  /// * `leaf` — card 24 glass, field 16, button 24 (Leafora).
  /// * `noir` — card 16, field 14, button 14 (Unify's 14–18 range).
  /// * `pop` — card 20, field 20, button 20 (rounded, friendly).
  static SmartShapeForPreset of(SmartPreset preset) {
    return switch (preset) {
      SmartPreset.azure => const SmartShapeForPreset(
          card: 16, field: 12, button: 28, sheet: 24, isPillButton: true),
      SmartPreset.leaf => const SmartShapeForPreset(
          card: 24, field: 16, button: 24, sheet: 24, isPillButton: false),
      SmartPreset.noir => const SmartShapeForPreset(
          card: 16, field: 14, button: 14, sheet: 18, isPillButton: false),
      SmartPreset.pop => const SmartShapeForPreset(
          card: 20, field: 20, button: 20, sheet: 24, isPillButton: false),
    };
  }
}
