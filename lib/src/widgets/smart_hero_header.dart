// ignore_for_file: deprecated_member_use
// See CHANGELOG "Compatibility".

import 'package:flutter/material.dart';

import '../palette.dart';
import '../shape.dart';
import '../tokens.dart';

/// A per-preset hero / stat band — the top of a home, onboarding or profile
/// screen.
///
/// The treatment comes from the active theme, so the band is on-identity with
/// no colour arguments at the call site:
///
/// * `azure` — the Finpay **blue→periwinkle gradient** card (`#3B5BFE` →
///   `#6D84FF`), white copy.
/// * `leaf` light — forest tonal band; `leaf` dark — the **Leafora glass card**
///   (white 8% fill, white 14% border, radius 24) over the `#16251C` base.
/// * `noir` — dark tonal band with an optional **cyan radial glow** at 8–12%
///   opacity; light variant uses the cyan→blue CTA gradient with navy ink.
/// * `pop` — lavender gradient (`#C9B6F5` → `#E8DEFF`) with dark ink.
///
/// Content is language-agnostic: anything can go in [child], and
/// [title]/[subtitle] are a convenience for the common case.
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
    this.showGlow = true,
  });

  /// Headline text, styled with `headlineMedium` in the band's ink colour.
  final String? title;

  /// Supporting line under [title].
  final String? subtitle;

  /// Arbitrary content below the header text (stat rows, charts, …).
  final Widget? child;

  /// Optional widget pinned before the badge/title row (avatar, back button).
  final Widget? leading;

  /// Optional widget pinned after the badge row (settings icon, menu).
  final Widget? trailing;

  /// Small pill above the title — an eyebrow label, plan name or status.
  final Widget? badge;

  /// Inner padding. Defaults to a 20 px gutter with a roomy bottom.
  final EdgeInsetsGeometry padding;

  /// Overrides the preset gradient (rarely needed — prefer the theme).
  final List<Color>? gradient;

  /// Whether the `noir` dark radial glow is painted. Ignored by other presets.
  final bool showGlow;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final SmartPalette palette = SmartTokens.of(context);
    final SmartShapeForPreset radii = SmartShapeForPreset.of(palette.preset);
    final List<Color> stops = gradient ?? palette.heroGradient;
    final Color ink = _inkOn(stops, palette);

    final TextStyle? titleStyle =
        theme.textTheme.headlineMedium?.copyWith(color: ink);
    final TextStyle? subtitleStyle = theme.textTheme.bodyMedium?.copyWith(
      color: ink.withValues(alpha: 0.86),
    );

    final Widget band = DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: stops,
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        color: palette.isGlass ? palette.glassFill : null,
        border: palette.isGlass
            ? Border.all(color: palette.glassBorder ?? palette.outline)
            : null,
        borderRadius: BorderRadius.vertical(
          bottom: Radius.circular(radii.sheet),
        ),
      ),
      child: Padding(
        padding: padding,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            if (badge != null || leading != null || trailing != null) ...<Widget>[
              _TopRow(
                leading: leading,
                badge: badge,
                trailing: trailing,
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
    );

    // Leafora glass: the translucent fill is the whole point, so it must be
    // composited *over* the preset base rather than painted flat.
    final Color? glow = palette.radialGlow;
    final Widget wrapped = palette.isGlass
        ? ColoredBox(color: palette.surface, child: band)
        : band;

    return Semantics(
      container: true,
      header: true,
      child: glow != null && showGlow
          ? Stack(
              children: <Widget>[
                wrapped,
                Positioned.fill(
                  child: IgnorePointer(
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.vertical(
                          bottom: Radius.circular(radii.sheet),
                        ),
                        gradient: RadialGradient(
                          center: const Alignment(0.7, -0.9),
                          radius: 0.9,
                          colors: <Color>[glow, glow.withValues(alpha: 0)],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            )
          : wrapped,
    );
  }

  /// Ink colour for a band: whichever of white / [SmartPalette.onSurface] wins
  /// on the gradient's lightest stop, so custom gradients stay readable.
  static Color _inkOn(List<Color> stops, SmartPalette palette) {
    if (stops.isEmpty) {
      return palette.onPrimary;
    }
    final double lightest = stops
        .map((Color c) => c.computeLuminance())
        .reduce((double a, double b) => a > b ? a : b);
    // >0.5 luminance is a light band → dark ink; otherwise white.
    return lightest > 0.5 ? palette.onSurface : Colors.white;
  }
}

class _TopRow extends StatelessWidget {
  const _TopRow({this.leading, this.badge, this.trailing});

  final Widget? leading;
  final Widget? badge;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        if (leading != null) ...<Widget>[leading!, const SizedBox(width: 12)],
        if (badge != null) badge!,
        const Spacer(),
        if (trailing != null) trailing!,
      ],
    );
  }
}
