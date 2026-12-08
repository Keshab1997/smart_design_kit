// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';

import '../palette.dart';
import '../shape.dart';
import '../tokens.dart';

/// A tonal/gradient hero band: the top of a home, onboarding or profile screen.
///
/// The gradient comes from the active theme's preset ([SmartPalette.heroGradient]),
/// so the band is automatically on-identity — no colour arguments at the call
/// site. Content is language-agnostic: any widget can sit in [child], and
/// [title]/[subtitle] are a convenience for the common case.
///
/// ```dart
/// SmartHeroHeader(
///   title: 'খরচ ডায়েরি',
///   subtitle: 'এই মাসের হিসাব',
///   child: Text('৳ ১২,৪০০'),
/// )
/// ```
class SmartHeroHeader extends StatelessWidget {
  /// Creates a hero header.
  const SmartHeroHeader({
    super.key,
    this.title,
    this.subtitle,
    this.child,
    this.leading,
    this.trailing,
    this.badge,
    this.padding = const EdgeInsets.fromLTRB(20, 24, 20, 28),
    this.gradient,
  });

  /// Headline text, styled with `headlineMedium` in the on-primary colour.
  final String? title;

  /// Supporting line under [title].
  final String? subtitle;

  /// Arbitrary content below the header text (stat rows, charts, …).
  final Widget? child;

  /// Optional widget pinned before the title row (avatar, back button).
  final Widget? leading;

  /// Optional widget pinned after the title row (settings icon, menu).
  final Widget? trailing;

  /// Small pill above the title — an eyebrow label, plan name or status.
  final Widget? badge;

  /// Inner padding. Defaults to a 20 px gutter with a roomy bottom.
  final EdgeInsetsGeometry padding;

  /// Overrides the preset gradient (rarely needed — prefer the theme).
  final List<Color>? gradient;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final SmartPalette palette = SmartTokens.of(context);
    final List<Color> stops = gradient ?? palette.heroGradient;
    final Color ink = stops.isEmpty
        ? palette.onPrimary
        : (stops.first.computeLuminance() > 0.5
            ? const Color(0xFF1A1A1A)
            : Colors.white);

    final TextStyle? titleStyle =
        theme.textTheme.headlineMedium?.copyWith(color: ink);
    final TextStyle? subtitleStyle = theme.textTheme.bodyMedium?.copyWith(
      color: ink.withValues(alpha: 0.82),
    );

    return Semantics(
      container: true,
      header: true,
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: stops,
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: const BorderRadius.vertical(
            bottom: Radius.circular(SmartShape.xl),
          ),
        ),
        child: Padding(
          padding: padding,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              if (badge != null || leading != null || trailing != null) ...<
                Widget>[
                Row(
                  children: <Widget>[
                    if (leading != null) ...<Widget>[
                      leading!,
                      const SizedBox(width: 12),
                    ],
                    if (badge != null) badge!,
                    const Spacer(),
                    if (trailing != null) trailing!,
                  ],
                ),
                const SizedBox(height: 14),
              ],
              if (title != null)
                Text(
                  title!,
                  style: titleStyle,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              if (title != null && subtitle != null) const SizedBox(height: 6),
              if (subtitle != null)
                Text(
                  subtitle!,
                  style: subtitleStyle,
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                ),
              if (child != null) ...<Widget>[
                if (title != null || subtitle != null) const SizedBox(height: 20),
                child!,
              ],
            ],
          ),
        ),
      ),
    );
  }
}
