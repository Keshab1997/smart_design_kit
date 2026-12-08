// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';

/// Curated look-and-feel presets shipped with `smart_design_kit`.
///
/// A preset is a *whole identity*, not a single seed colour: each one defines
/// every hue the Material 3 `ColorScheme` needs, in both brightnesses. That is
/// what makes an app look designed rather than auto-generated — seeding from
/// one colour still produces the same neutral greys for everyone.
enum SmartPreset {
  /// Warm cream surface, ink text, deep terracotta and forest green accents.
  ///
  /// Premium editorial. The default light theme: paper-like and calm, with
  /// enough warmth that long reading screens (khata, invoices, statements)
  /// don't feel clinical.
  ivory,

  /// Deep green with gold — cultural and festive.
  ///
  /// Built for Bengali-first consumer apps: the green reads as the familiar
  /// "success / brand" tone, gold carries celebration without neon.
  bengal,

  /// Blue-black surfaces, electric cyan and violet accents.
  ///
  /// Modern and slightly technical. The default dark theme: OLED-friendly
  /// background, high-chroma accents for chat, AI and dashboard screens.
  midnight,

  /// High-energy magenta and orange.
  ///
  /// Youth and play: quiz, games, edtech. Loud on purpose, still contrast-safe.
  vibrant,
}

/// Human-readable preset name, for pickers, debug banners and docs.
extension SmartPresetLabel on SmartPreset {
  /// Short display label ("Ivory", "Bengal", …).
  String get label => switch (this) {
        SmartPreset.ivory => 'Ivory',
        SmartPreset.bengal => 'Bengal',
        SmartPreset.midnight => 'Midnight',
        SmartPreset.vibrant => 'Vibrant',
      };

  /// The preset that matches this one's brightness (light for `ivory`,
  /// `bengal`, `vibrant`; dark for `midnight`).
  Brightness get preferredBrightness =>
      this == SmartPreset.midnight ? Brightness.dark : Brightness.light;
}
