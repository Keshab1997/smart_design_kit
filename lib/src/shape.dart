// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';

/// Corner-radius tokens and ready-made [ShapeBorder]s.
///
/// Apps kept inventing `BorderRadius.circular(12)` in one screen and `16` in
/// the next; the result reads as sloppy even when each screen is fine on its
/// own. These four radii are the whole scale — reach for them instead of a
/// literal, and the corners stay consistent across an app.
abstract final class SmartShape {
  /// Extra-small radius: 8 logical pixels. Chips, badges, small avatars.
  static const double sm = 8;

  /// Medium radius: 12. Default for inputs and buttons.
  static const double md = 12;

  /// Large radius: 20. Cards, tiles, sheets.
  static const double lg = 20;

  /// Extra-large radius: 28. Hero bands, dialogs, full-screen panels.
  static const double xl = 28;

  /// `sm` as a [BorderRadius].
  static const BorderRadius smRadius = BorderRadius.all(Radius.circular(sm));

  /// `md` as a [BorderRadius].
  static const BorderRadius mdRadius = BorderRadius.all(Radius.circular(md));

  /// `lg` as a [BorderRadius].
  static const BorderRadius lgRadius = BorderRadius.all(Radius.circular(lg));

  /// `xl` as a [BorderRadius].
  static const BorderRadius xlRadius = BorderRadius.all(Radius.circular(xl));

  /// Pill radius for fully rounded chips and badges.
  static const BorderRadius pillRadius = BorderRadius.all(Radius.circular(999));

  /// Card / tile outline — large radius, no side.
  static const ShapeBorder card = RoundedRectangleBorder(borderRadius: lgRadius);

  /// Button outline — medium radius, no side (filled and outlined alike).
  static const ShapeBorder button =
      RoundedRectangleBorder(borderRadius: mdRadius);

  /// Input outline — medium radius, no side.
  ///
  /// Uniform by design: `InputDecorationTheme` applies the same shape to
  /// outlined, filled and underline fields so a form never mixes treatments.
  static const ShapeBorder input =
      RoundedRectangleBorder(borderRadius: mdRadius);

  /// Dialog / sheet outline — extra-large radius.
  static const ShapeBorder dialog =
      RoundedRectangleBorder(borderRadius: xlRadius);
}
