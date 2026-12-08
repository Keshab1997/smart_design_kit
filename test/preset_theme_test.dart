// Gate: every preset × both brightnesses must build a usable, contrast-safe
// theme. Contrast is checked with a local WCAG helper — no golden files, no
// third-party matcher.
import 'dart:math' as math;

// Same Flutter 3.22–3.50 compatibility note as lib/: see CHANGELOG.
// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:smart_design_kit/smart_design_kit.dart';

/// WCAG 2.1 relative luminance of [color].
double relativeLuminance(Color color) {
  double channel(double c) {
    return c <= 0.03928 ? c / 12.92 : math.pow((c + 0.055) / 1.055, 2.4) as double;
  }

  return 0.2126 * channel(color.r) +
      0.7152 * channel(color.g) +
      0.0722 * channel(color.b);
}

/// WCAG 2.1 contrast ratio between two opaque colours (1.0 – 21.0).
double contrastRatio(Color a, Color b) {
  final double la = relativeLuminance(a);
  final double lb = relativeLuminance(b);
  final double hi = math.max(la, lb);
  final double lo = math.min(la, lb);
  return (hi + 0.05) / (lo + 0.05);
}

void main() {
  group('every preset builds in both brightnesses', () {
    for (final SmartPreset preset in SmartPreset.values) {
      for (final Brightness brightness in Brightness.values) {
        final String name = '${preset.name}/${brightness.name}';

        test('$name: ThemeData builds', () {
          final ThemeData theme = brightness == Brightness.light
              ? SmartTheme.light(preset: preset)
              : SmartTheme.dark(preset: preset);

          expect(theme.useMaterial3, isTrue);
          expect(theme.brightness, brightness);
          expect(theme.colorScheme.brightness, brightness);
          expect(theme.scaffoldBackgroundColor, isNotNull);
        });

        test('$name: textTheme is complete and Bengali-safe', () {
          final ThemeData theme = brightness == Brightness.light
              ? SmartTheme.light(preset: preset)
              : SmartTheme.dark(preset: preset);
          final TextTheme text = theme.textTheme;

          final List<TextStyle?> roles = <TextStyle?>[
            text.displayLarge,
            text.displayMedium,
            text.displaySmall,
            text.headlineLarge,
            text.headlineMedium,
            text.headlineSmall,
            text.titleLarge,
            text.titleMedium,
            text.titleSmall,
            text.bodyLarge,
            text.bodyMedium,
            text.bodySmall,
            text.labelLarge,
            text.labelMedium,
            text.labelSmall,
          ];

          for (final TextStyle? style in roles) {
            expect(style, isNotNull, reason: 'a text role is missing');
            expect(style!.fontSize, isNotNull);
            // Matras above and descenders below need room: never below 1.45.
            expect(style.height, isNotNull);
            expect(style.height!, greaterThanOrEqualTo(1.45),
                reason: 'leading too tight for Bengali glyphs');
          }
        });

        test('$name: key colour pairs meet 4.5:1', () {
          final SmartPalette p = SmartTheme.palette(
            preset,
            brightness: brightness,
          );

          final Map<String, List<Color>> pairs = <String, List<Color>>{
            'primary/onPrimary': <Color>[p.primary, p.onPrimary],
            'secondary/onSecondary': <Color>[p.secondary, p.onSecondary],
            'tertiary/onTertiary': <Color>[p.tertiary, p.onTertiary],
            'surface/onSurface': <Color>[p.surface, p.onSurface],
            'primaryContainer/onPrimaryContainer': <Color>[
              p.primaryContainer,
              p.onPrimaryContainer,
            ],
            'secondaryContainer/onSecondaryContainer': <Color>[
              p.secondaryContainer,
              p.onSecondaryContainer,
            ],
            'tertiaryContainer/onTertiaryContainer': <Color>[
              p.tertiaryContainer,
              p.onTertiaryContainer,
            ],
          };

          pairs.forEach((String label, List<Color> pair) {
            final double ratio = contrastRatio(pair[0], pair[1]);
            expect(ratio, greaterThanOrEqualTo(4.5),
                reason: '$name $label is only ${ratio.toStringAsFixed(2)}:1');
          });
        });

        test('$name: hero gradient has two stops', () {
          final SmartPalette p =
              SmartTheme.palette(preset, brightness: brightness);
          expect(p.heroGradient, hasLength(2));
          expect(p.heroGradient[0], isNot(p.heroGradient[1]));
        });
      }
    }
  });

  group('defaults', () {
    test('light() defaults to the ivory preset', () {
      final ThemeData theme = SmartTheme.light();
      expect(theme.brightness, Brightness.light);
      expect(theme.colorScheme.primary,
          SmartTheme.palette(SmartPreset.ivory, brightness: Brightness.light).primary);
    });

    test('dark() defaults to the midnight preset', () {
      final ThemeData theme = SmartTheme.dark();
      expect(theme.brightness, Brightness.dark);
      expect(theme.colorScheme.primary,
          SmartTheme.palette(SmartPreset.midnight, brightness: Brightness.dark).primary);
    });

    test('midnight is the only dark-first preset', () {
      for (final SmartPreset preset in SmartPreset.values) {
        expect(
          preset.preferredBrightness,
          preset == SmartPreset.midnight ? Brightness.dark : Brightness.light,
        );
      }
    });
  });

  group('type scale', () {
    test('scale() multiplies font sizes', () {
      final TextTheme normal = SmartType.scale();
      final TextTheme bigger = SmartType.scale(scale: 1.3);

      expect(bigger.bodyMedium!.fontSize,
          closeTo(normal.bodyMedium!.fontSize! * 1.3, 0.001));
      expect(bigger.bodyMedium!.height, normal.bodyMedium!.height);
    });

    test('scale() clamps absurd values', () {
      expect(SmartType.scale(scale: 9).bodyLarge!.fontSize,
          SmartType.scale(scale: 1.6).bodyLarge!.fontSize);
      expect(SmartType.scale(scale: 0.01).bodyLarge!.fontSize,
          SmartType.scale(scale: 0.8).bodyLarge!.fontSize);
    });

    test('fontFamily override propagates through SmartTheme', () {
      final ThemeData theme =
          SmartTheme.light(fontFamily: 'Noto Sans Bengali');

      expect(theme.textTheme.bodyLarge!.fontFamily, 'Noto Sans Bengali');
      expect(theme.textTheme.displayLarge!.fontFamily, 'Noto Sans Bengali');
      expect(theme.textTheme.labelSmall!.fontFamily, 'Noto Sans Bengali');
    });

    test('textScale reaches the theme textTheme', () {
      final ThemeData theme = SmartTheme.dark(textScale: 1.25);
      final TextTheme base = SmartType.scale(scale: 1.25);
      expect(theme.textTheme.bodyLarge!.fontSize, base.bodyLarge!.fontSize);
    });
  });

  group('tokens', () {
    test('shape radii are ordered and exposed as borders', () {
      expect(SmartShape.sm, lessThan(SmartShape.md));
      expect(SmartShape.md, lessThan(SmartShape.lg));
      expect(SmartShape.lg, lessThan(SmartShape.xl));
      expect(SmartShape.card, isA<ShapeBorder>());
      expect(SmartShape.button, isA<ShapeBorder>());
      expect(SmartShape.input, isA<ShapeBorder>());
    });

    test('exactly four presets ship', () {
      expect(SmartPreset.values, hasLength(4));
      expect(
        SmartPreset.values.map((SmartPreset p) => p.label).toList(),
        <String>['Ivory', 'Bengal', 'Midnight', 'Vibrant'],
      );
    });

    test('palettes are distinct per preset', () {
      final Set<Color> primaries = <Color>{
        for (final SmartPreset preset in SmartPreset.values)
          SmartTheme.palette(preset, brightness: Brightness.light).primary,
      };
      expect(primaries, hasLength(4));
    });
  });
}
