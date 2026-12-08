// ignore_for_file: deprecated_member_use
// See CHANGELOG "Compatibility".

import 'package:flutter/material.dart';

import '../palette.dart';
import '../shape.dart';
import '../tokens.dart';

/// Which preset accent a [SmartStatTile] paints itself with.
///
/// Kept as an enum (not a `Color`) so a tile cannot drift off-palette.
enum SmartStatTone {
  /// Brand colour — the default.
  primary,

  /// Secondary accent (crimson on `leaf`, blue on `noir`, mint on `pop`).
  secondary,

  /// Tertiary accent (cyan on `noir`, amber on `leaf`, violet in `pop`).
  tertiary,

  /// The call-to-action gradient (`noir` cyan→blue, `pop` orange).
  cta,
}

/// A label / value / icon card — the unit of every dashboard and summary row.
///
/// Theme-driven: tint, border, radius and text colours all come from the active
/// palette, so one widget looks native in all four presets and both
/// brightnesses. `leaf` uses the **glass** treatment in dark mode, `pop` gets
/// its 20 px cards, `noir` its 16 px ones.
class SmartStatTile extends StatelessWidget {
  /// Creates a stat tile.
  const SmartStatTile({
    super.key,
    required this.label,
    required this.value,
    this.icon,
    this.tone = SmartStatTone.primary,
    this.caption,
    this.onTap,
    this.gradient = false,
  });

  /// What the number means ("এই মাসের খরচ", "Streak").
  final String label;

  /// The number or headline value, already formatted by the caller.
  final String value;

  /// Optional leading icon.
  final IconData? icon;

  /// Which accent to paint with.
  final SmartStatTone tone;

  /// Optional footnote under the value (delta, unit, period).
  final String? caption;

  /// Makes the tile tappable (adds ink + a `button` semantic role).
  final VoidCallback? onTap;

  /// Paints the tile with the preset's CTA/stat gradient instead of a flat
  /// surface — the Finpay blue→periwinkle stat card, the Unify cyan→blue CTA
  /// card, the Pop orange→amber card.
  final bool gradient;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final SmartPalette palette = SmartTokens.of(context);
    final SmartShapeForPreset radii = SmartShapeForPreset.of(palette.preset);

    final (Color accent, Color container, Color onContainer) = switch (tone) {
      SmartStatTone.primary => (
          palette.primaryText,
          palette.primaryContainer,
          palette.onPrimaryContainer,
        ),
      SmartStatTone.secondary => (
          palette.secondary,
          palette.secondaryContainer,
          palette.onSecondaryContainer,
        ),
      SmartStatTone.tertiary => (
          palette.tertiary,
          palette.tertiaryContainer,
          palette.onTertiaryContainer,
        ),
      SmartStatTone.cta => (palette.cta, palette.cta, palette.onCta),
    };

    final List<Color>? stops = gradient ? palette.ctaGradient : null;
    final Color ink = stops == null
        ? palette.onSurface
        : _inkOn(stops, palette);
    final Color subInk = stops == null
        ? palette.onSurfaceVariant
        : ink.withValues(alpha: 0.84);

    final Widget content = Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          if (icon != null) ...<Widget>[
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                // Spec `azure`: tinted circular icon in list/stat rows.
                color: gradient
                    ? Colors.white.withValues(alpha: 0.22)
                    : container,
                shape: BoxShape.circle,
              ),
              child: Icon(
                icon,
                size: 20,
                color: gradient ? ink : onContainer,
              ),
            ),
            const SizedBox(width: 12),
          ],
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                Text(
                  label,
                  style: theme.textTheme.labelMedium?.copyWith(color: subInk),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Text(
                  value,
                  style: theme.textTheme.headlineSmall?.copyWith(color: ink),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                if (caption != null) ...<Widget>[
                  const SizedBox(height: 2),
                  Text(
                    caption!,
                    style: theme.textTheme.bodySmall?.copyWith(color: subInk),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );

    final BoxDecoration decoration = BoxDecoration(
      color: stops == null
          ? (palette.isGlass
              ? palette.glassFill
              : palette.surfaceContainer)
          : null,
      gradient: stops == null
          ? null
          : LinearGradient(
              colors: stops,
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
      borderRadius: radii.cardRadius,
      border: Border.all(
        color: stops != null
            ? Colors.transparent
            : (palette.isGlass
                ? (palette.glassBorder ?? palette.outline)
                : palette.outline),
      ),
    );

    final Widget card = DecoratedBox(decoration: decoration, child: content);

    if (onTap == null) {
      return Semantics(container: true, label: '$label: $value', child: card);
    }
    return Semantics(
      container: true,
      button: true,
      label: '$label: $value',
      child: Material(
        color: Colors.transparent,
        borderRadius: radii.cardRadius,
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: DecoratedBox(decoration: decoration, child: content),
        ),
      ),
    );
  }

  static Color _inkOn(List<Color> stops, SmartPalette palette) {
    if (stops.isEmpty) {
      return palette.onCta;
    }
    final double lightest = stops
        .map((Color c) => c.computeLuminance())
        .reduce((double a, double b) => a > b ? a : b);
    return lightest > 0.5 ? palette.onCta : Colors.white;
  }
}

/// The accent colour for [tone] in [palette] — exposed so callers can tint a
/// custom row with the same token the widget uses.
Color smartToneColor(SmartPalette palette, SmartStatTone tone) => switch (tone) {
      SmartStatTone.primary => palette.primaryText,
      SmartStatTone.secondary => palette.secondary,
      SmartStatTone.tertiary => palette.tertiary,
      SmartStatTone.cta => palette.cta,
    };
