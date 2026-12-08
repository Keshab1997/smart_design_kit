// ignore_for_file: deprecated_member_use
// See CHANGELOG "Compatibility".

import 'package:flutter/material.dart';

import '../palette.dart';
import '../shape.dart';
import '../tokens.dart';

/// A small tonal pill: statuses, counts, eyebrow labels, plan names.
///
/// The fourth signature widget. It earns its place because badges were being
/// reinvented per screen (`Container` + hardcoded `Color(0xFF...)` + a radius
/// literal), which is exactly how a curated palette stops looking curated. It
/// is design-system-native: three tones, three sizes, no colour arguments.
class SmartBadge extends StatelessWidget {
  /// Creates a badge.
  const SmartBadge(
    this.label, {
    super.key,
    this.tone = SmartBadgeTone.primary,
    this.size = SmartBadgeSize.medium,
    this.icon,
  });

  /// Badge text. Kept short by convention ("নতুন", "Pro", "৩").
  final String label;

  /// Which preset accent to tint with.
  final SmartBadgeTone tone;

  /// Badge scale.
  final SmartBadgeSize size;

  /// Optional leading icon, sized to the badge.
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final SmartPalette palette = SmartTokens.of(context);

    final (Color container, Color onContainer) = switch (tone) {
      SmartBadgeTone.primary => (
          palette.primaryContainer,
          palette.onPrimaryContainer,
        ),
      SmartBadgeTone.secondary => (
          palette.secondaryContainer,
          palette.onSecondaryContainer,
        ),
      SmartBadgeTone.tertiary => (
          palette.tertiaryContainer,
          palette.onTertiaryContainer,
        ),
      SmartBadgeTone.neutral => (
          palette.surfaceContainerHigh,
          palette.onSurfaceVariant,
        ),
      SmartBadgeTone.cta => (palette.cta, palette.onCta),
    };

    final (double padH, double padV, TextStyle? style) = switch (size) {
      SmartBadgeSize.small => (
          8.0,
          3.0,
          theme.textTheme.labelSmall?.copyWith(color: onContainer),
        ),
      SmartBadgeSize.medium => (
          12.0,
          5.0,
          theme.textTheme.labelMedium?.copyWith(color: onContainer),
        ),
    };
    final double iconSize =
        size == SmartBadgeSize.small ? 12 : 14;

    return Semantics(
      container: true,
      label: label,
      excludeSemantics: true,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: container,
          borderRadius: SmartShape.pillRadius,
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: padH, vertical: padV),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              if (icon != null) ...<Widget>[
                Icon(icon, size: iconSize, color: onContainer),
                const SizedBox(width: 4),
              ],
              Text(label, style: style),
            ],
          ),
        ),
      ),
    );
  }
}

/// Tones a [SmartBadge] can take.
enum SmartBadgeTone {
  /// Brand tint — default status.
  primary,

  /// Secondary accent (positive / "new" / success-ish).
  secondary,

  /// Expressive accent (highlight / streak / promo).
  tertiary,

  /// Quiet neutral — counts, muted metadata.
  neutral,

  /// The preset's call-to-action colour (`pop` orange, `noir` cyan).
  cta,
}

/// Sizes a [SmartBadge] can take.
enum SmartBadgeSize {
  /// Dense: inline with body small, 12 px icon.
  small,

  /// Default: inline with labels, 14 px icon.
  medium,
}
