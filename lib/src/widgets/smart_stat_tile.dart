// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';

import '../palette.dart';
import '../shape.dart';
import '../tokens.dart';

/// Which preset colour a [SmartStatTile] paints itself with.
///
/// Kept as an enum (not a `Color`) so a tile cannot drift off-palette.
enum SmartStatTone {
  /// Brand colour — the default.
  primary,

  /// Secondary accent, often "success"-ish (income, streak, score).
  secondary,

  /// Tertiary accent — the expressive tone (warning-free emphasis).
  tertiary,
}

/// A label / value / icon card — the unit of every dashboard and summary row.
///
/// Theme-driven: the tint, border and text colours all come from the active
/// palette, so one widget looks native in all four presets and both
/// brightnesses.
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

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final SmartPalette palette = SmartTokens.of(context);

    final (Color accent, Color container, Color onContainer) = switch (tone) {
      SmartStatTone.primary => (
          palette.primary,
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
    };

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
                color: container,
                borderRadius: SmartShape.smRadius,
              ),
              child: Icon(icon, size: 20, color: onContainer),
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
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: palette.onSurfaceVariant,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Text(
                  value,
                  style: theme.textTheme.headlineSmall?.copyWith(
                    color: palette.onSurface,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                if (caption != null) ...<Widget>[
                  const SizedBox(height: 2),
                  Text(
                    caption!,
                    style: theme.textTheme.bodySmall,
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

    final Widget card = DecoratedBox(
      decoration: BoxDecoration(
        color: palette.surfaceContainer,
        borderRadius: SmartShape.lgRadius,
        border: Border.all(color: palette.outlineVariant),
      ),
      child: content,
    );

    if (onTap == null) {
      return Semantics(container: true, label: '$label: $value', child: card);
    }
    return Semantics(
      container: true,
      button: true,
      label: '$label: $value',
      child: Material(
        color: Colors.transparent,
        borderRadius: SmartShape.lgRadius,
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: palette.surfaceContainer,
              borderRadius: SmartShape.lgRadius,
              border: Border.all(color: palette.outlineVariant),
            ),
            child: content,
          ),
        ),
      ),
    );
  }
}

/// Convenience: a small accent bar toned like a [SmartStatTone]. Used by
/// [SmartBadge] and available to callers who need the same tint inline.
Color smartToneColor(SmartPalette palette, SmartStatTone tone) =>
    switch (tone) {
      SmartStatTone.primary => palette.primary,
      SmartStatTone.secondary => palette.secondary,
      SmartStatTone.tertiary => palette.tertiary,
    };
