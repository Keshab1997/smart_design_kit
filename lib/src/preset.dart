// The kit supports Flutter 3.22 – current stable; `package:material_ui` only
// exists at the top of that range, so the classic entry point is the
// compatible one. See CHANGELOG "Compatibility".
// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';

/// The four curated identities shipped with `smart_design_kit`.
///
/// Each preset is a complete look — colours **and** shape/type character — not
/// a seed colour. That is what stops an app looking like default Material:
/// Material's own tonal maths would give every project the same neutral greys.
///
/// | preset | light | dark | reference character |
/// |---|---|---|---|
/// | `azure` (default light) | Finpay — white/`#F6F7FB`, electric blue `#3B5BFE`, w800 tight headlines | same idea on navy-tinted surfaces | fintech, clean |
/// | `leaf` | Cashpol — cream `#F6F2E9`, forest `#17512F`, crimson `#C0392B` | Leafora — `#16251C` with glass cards | eco, natural |
/// | `noir` (default dark) | white bg, navy ink `#0A1220`, cyan/blue accents | Unify — `#05070C`, cyan `#22D3EE` → blue `#3B82F6` CTA | dashboards, AI |
/// | `pop` | lavender `#EDE7FE`, violet `#7C4DFF`, orange CTA `#F97316` | `#17142B` cards `#252044` | quiz, games, edtech |
enum SmartPreset {
  /// Clean fintech: white surfaces, electric blue, tight w800 headlines.
  ///
  /// The default light theme.
  azure,

  /// Natural eco: cream paper and forest green, crimson for emphasis.
  ///
  /// Dark variant is the glassmorphic "Leafora" treatment.
  leaf,

  /// Dark dashboards: near-black, cyan-to-blue gradients, navy-tinted light
  /// variant.
  ///
  /// The default dark theme.
  noir,

  /// Playful edtech: lavender, violet, orange CTA, multicolour chips.
  pop,
}

/// Human-readable preset name, for pickers, debug banners and docs.
extension SmartPresetLabel on SmartPreset {
  /// Short display label ("Azure", "Leaf", …).
  String get label => switch (this) {
        SmartPreset.azure => 'Azure',
        SmartPreset.leaf => 'Leaf',
        SmartPreset.noir => 'Noir',
        SmartPreset.pop => 'Pop',
      };

  /// The brightness this preset was *designed* for first.
  ///
  /// `noir` is a dark-first identity; the other three are light-first. Both
  /// brightnesses ship for every preset either way.
  Brightness get preferredBrightness =>
      this == SmartPreset.noir ? Brightness.dark : Brightness.light;
}
