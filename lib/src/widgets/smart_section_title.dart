// ignore_for_file: deprecated_member_use
// See CHANGELOG "Compatibility".

import 'package:flutter/material.dart';

import '../palette.dart';
import '../shape.dart';
import '../tokens.dart';

/// A section header: title, optional subtitle, optional trailing action.
///
/// Replaces the hand-rolled `Row(Text('আজকের খরচ'), TextButton('সব দেখুন'))`
/// that every screen used to invent, and keeps the vertical rhythm identical
/// across an app.
class SmartSectionTitle extends StatelessWidget {
  /// Creates a section title.
  const SmartSectionTitle({
    super.key,
    required this.title,
    this.subtitle,
    this.trailing,
    this.icon,
    this.padding = const EdgeInsets.only(bottom: 12),
  });

  /// The section heading. Required — a header with no title is a spacing bug,
  /// not a design.
  final String title;

  /// Supporting line under the heading.
  final String? subtitle;

  /// Trailing widget (a text button, a count chip, a "see all" arrow).
  final Widget? trailing;

  /// Optional leading icon, tinted with the readable preset accent.
  final IconData? icon;

  /// Outer padding. Defaults to a 12 px bottom gutter.
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final SmartPalette palette = SmartTokens.of(context);
    final SmartShapeForPreset radii = SmartShapeForPreset.of(palette.preset);

    final Widget heading = Row(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        if (icon != null) ...<Widget>[
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: palette.primaryContainer,
              borderRadius: BorderRadius.circular(radii.field),
            ),
            child: Icon(icon, size: 18, color: palette.onPrimaryContainer),
          ),
          const SizedBox(width: 10),
        ],
        Flexible(
          child: Text(
            title,
            style: theme.textTheme.titleLarge,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );

    return Padding(
      padding: padding,
      child: Row(
        children: <Widget>[
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                heading,
                if (subtitle != null) ...<Widget>[
                  const SizedBox(height: 4),
                  Text(
                    subtitle!,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: palette.onSurfaceVariant,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ],
            ),
          ),
          if (trailing != null) ...<Widget>[
            const SizedBox(width: 12),
            trailing!,
          ],
        ],
      ),
    );
  }
}
