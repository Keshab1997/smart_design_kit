// Gate: every preset × both brightnesses must build a usable, contrast-safe
// theme built to the reference specs. Contrast is checked with a local WCAG
// helper — no golden files, no third-party matcher.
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

/// Every fg/bg pair the kit promises at 4.5:1.
Map<String, List<Color>> pairsFor(SmartPalette p) => <String, List<Color>>{
      'primary/onPrimary': <Color>[p.primary, p.onPrimary],
      'secondary/onSecondary': <Color>[p.secondary, p.onSecondary],
      'tertiary/onTertiary': <Color>[p.tertiary, p.onTertiary],
      'primaryText/surface': <Color>[p.primaryText, p.surface],
      'primaryText/surfaceContainer': <Color>[p.primaryText, p.surfaceContainer],
      'onSurface/surface': <Color>[p.onSurface, p.surface],
      'onSurface/surfaceContainer': <Color>[p.onSurface, p.surfaceContainer],
      'onSurfaceVariant/surface': <Color>[p.onSurfaceVariant, p.surface],
      'onSurfaceVariant/surfaceContainer': <Color>[
        p.onSurfaceVariant,
        p.surfaceContainer,
      ],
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
      'cta/onCta': <Color>[p.cta, p.onCta],
      'error/onError': <Color>[p.error, p.onError],
    };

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
          expect(theme.extension<SmartTokens>(), isNotNull);
        });

        test('$name: textTheme is complete and Bengali-safe', () {
          final ThemeData theme = brightness == Brightness.light
              ? SmartTheme.light(preset: preset)
              : SmartTheme.dark(preset: preset);
          final List<TextStyle?> roles = <TextStyle?>[
            theme.textTheme.displayLarge,
            theme.textTheme.displayMedium,
            theme.textTheme.displaySmall,
            theme.textTheme.headlineLarge,
            theme.textTheme.headlineMedium,
            theme.textTheme.headlineSmall,
            theme.textTheme.titleLarge,
            theme.textTheme.titleMedium,
            theme.textTheme.titleSmall,
            theme.textTheme.bodyLarge,
            theme.textTheme.bodyMedium,
            theme.textTheme.bodySmall,
            theme.textTheme.labelLarge,
            theme.textTheme.labelMedium,
            theme.textTheme.labelSmall,
          ];

          for (final TextStyle? style in roles) {
            expect(style, isNotNull, reason: 'a text role is missing');
            expect(style!.fontSize, isNotNull);
            expect(style.height, isNotNull);
            // Below-headline roles must clear the Bengali matra budget; the
            // editorial display/headline roles use the documented 1.15 at
            // >= 24 px (see SmartType dartdoc).
            if (style.fontSize! < 24) {
              expect(style.height!, greaterThanOrEqualTo(1.45),
                  reason: 'leading too tight for Bengali glyphs at '
                      '${style.fontSize}px');
            }
          }
        });

        test('$name: key colour pairs meet 4.5:1', () {
          final SmartPalette p =
              SmartTheme.palette(preset, brightness: brightness);

          pairsFor(p).forEach((String label, List<Color> pair) {
            final double ratio = contrastRatio(pair[0], pair[1]);
            expect(ratio, greaterThanOrEqualTo(4.5),
                reason: '$name $label is only ${ratio.toStringAsFixed(2)}:1');
          });
        });

        test('$name: gradients and chips are well formed', () {
          final SmartPalette p =
              SmartTheme.palette(preset, brightness: brightness);
          expect(p.heroGradient, hasLength(2));
          expect(p.ctaGradient, hasLength(2));
          expect(p.accentGradient, hasLength(2));
          expect(p.accentChips, hasLength(3));
          for (final List<Color> g in <List<Color>>[
            p.heroGradient,
            p.ctaGradient,
          ]) {
            expect(g[0], isNot(g[1]), reason: '$name gradient stops are equal');
          }
        });
      }
    }
  });

  group('spec hex values are honoured exactly', () {
    void expectHex(String what, Color actual, int expected) {
      expect(actual.toARGB32(), expected, reason: '$what must be spec-exact');
    }

    test('azure light — Finpay', () {
      final SmartPalette p =
          SmartTheme.palette(SmartPreset.azure, brightness: Brightness.light);
      expectHex('bg', p.surface, 0xFFF6F7FB);
      expectHex('surface', p.surfaceContainer, 0xFFFFFFFF);
      expectHex('ink', p.onSurface, 0xFF12131A);
      expectHex('subtext', p.onSurfaceVariant, 0xFF6B6D7A);
      expectHex('primary', p.primary, 0xFF3B5BFE);
      expectHex('onPrimary', p.onPrimary, 0xFFFFFFFF);
      expectHex('primaryContainer', p.primaryContainer, 0xFFE4E9FF);
      expectHex('outline', p.outline, 0xFFE6E8F2);
      expectHex('gradient start', p.heroGradient[0], 0xFF3B5BFE);
      expectHex('gradient end', p.heroGradient[1], 0xFF6D84FF);
    });

    test('leaf light — Cashpol', () {
      final SmartPalette p =
          SmartTheme.palette(SmartPreset.leaf, brightness: Brightness.light);
      expectHex('bg cream', p.surface, 0xFFF6F2E9);
      expectHex('surface', p.surfaceContainer, 0xFFFFFFFF);
      expectHex('forest primary', p.primary, 0xFF17512F);
      expectHex('crimson secondary', p.secondary, 0xFFC0392B);
      expectHex('ink', p.onSurface, 0xFF1C2B22);
    });

    test('leaf dark — Leafora glass', () {
      final SmartPalette p =
          SmartTheme.palette(SmartPreset.leaf, brightness: Brightness.dark);
      expectHex('base', p.surface, 0xFF16251C);
      expectHex('text cream', p.onSurface, 0xFFEEF3E8);
      expectHex('button sage', p.cta, 0xFFBFD8A8);
      expectHex('sage on-ink', p.onCta, 0xFF16251C);
      expect(p.isGlass, isTrue);
      // White 8% fill, white 14% border.
      expect(p.glassFill!.a, closeTo(0.08, 0.005));
      expect(p.glassBorder!.a, closeTo(0.14, 0.005));
      expect(p.glassFill!.r, 1.0);
    });

    test('noir dark — Unify', () {
      final SmartPalette p =
          SmartTheme.palette(SmartPreset.noir, brightness: Brightness.dark);
      expectHex('bg', p.surface, 0xFF05070C);
      expectHex('card', p.surfaceContainer, 0xFF0D131C);
      expectHex('border', p.outline, 0xFF1B2532);
      expectHex('text', p.onSurface, 0xFFE7ECF3);
      expectHex('sub', p.onSurfaceVariant, 0xFF8B96A5);
      expectHex('cyan accent', p.primary, 0xFF22D3EE);
      expectHex('blue accent', p.secondary, 0xFF60A5FA);
      expectHex('cta gradient start', p.ctaGradient[0], 0xFF22D3EE);
      expectHex('cta gradient end', p.ctaGradient[1], 0xFF3B82F6);
      expect(p.radialGlow, isNotNull);
      expect(p.radialGlow!.a, inInclusiveRange(0.06, 0.13));
    });

    test('noir light — white bg, navy ink, same accents', () {
      final SmartPalette d =
          SmartTheme.palette(SmartPreset.noir, brightness: Brightness.dark);
      final SmartPalette p =
          SmartTheme.palette(SmartPreset.noir, brightness: Brightness.light);
      expectHex('bg', p.surface, 0xFFFFFFFF);
      expectHex('navy ink', p.onSurface, 0xFF0A1220);
      // "Same accents" as the dark variant.
      expect(p.ctaGradient.first, d.ctaGradient.first);
      expect(p.ctaGradient.last, d.ctaGradient.last);
    });

    test('pop light — lavender + violet + orange CTA', () {
      final SmartPalette p =
          SmartTheme.palette(SmartPreset.pop, brightness: Brightness.light);
      expectHex('bg lavender', p.surface, 0xFFEDE7FE);
      expectHex('surface', p.surfaceContainer, 0xFFFFFFFF);
      expectHex('primary violet', p.primary, 0xFF7C4DFF);
      expectHex('cta orange', p.cta, 0xFFF97316);
      expectHex('success mint', p.secondaryContainer, 0xFFA7F3D0);
      expectHex('chip cyan', p.accentChips[0], 0xFF22D3EE);
      expectHex('chip amber', p.accentChips[1], 0xFFFBBF24);
      expectHex('chip pink', p.accentChips[2], 0xFFF472B6);
      expectHex('text', p.onSurface, 0xFF1F2430);
      // Spec: an alternative lavender gradient for hero usage.
      expectHex('lavender gradient', p.heroGradient[0], 0xFFC9B6F5);
      expectHex('lavender gradient end', p.heroGradient[1], 0xFFE8DEFF);
    });

    test('pop dark', () {
      final SmartPalette p =
          SmartTheme.palette(SmartPreset.pop, brightness: Brightness.dark);
      expectHex('bg', p.surface, 0xFF17142B);
      expectHex('card', p.surfaceContainer, 0xFF252044);
      expectHex('text', p.onSurface, 0xFFF2EFFF);
    });
  });

  group('defaults and shape character', () {
    test('light() defaults to azure, dark() to noir', () {
      expect(SmartTheme.light().brightness, Brightness.light);
      expect(
        SmartTheme.light().colorScheme.primary,
        SmartTheme.palette(SmartPreset.azure, brightness: Brightness.light)
            .primary,
      );
      expect(SmartTheme.dark().brightness, Brightness.dark);
      expect(
        SmartTheme.dark().colorScheme.primary,
        SmartTheme.palette(SmartPreset.noir, brightness: Brightness.dark)
            .primary,
      );
    });

    test('noir is the dark-first preset, the rest are light-first', () {
      for (final SmartPreset preset in SmartPreset.values) {
        expect(
          preset.preferredBrightness,
          preset == SmartPreset.noir ? Brightness.dark : Brightness.light,
        );
      }
    });

    test('exactly four presets with the specified names', () {
      expect(SmartPreset.values.map((SmartPreset p) => p.name).toList(),
          <String>['azure', 'leaf', 'noir', 'pop']);
      expect(SmartPreset.values.map((SmartPreset p) => p.label).toList(),
          <String>['Azure', 'Leaf', 'Noir', 'Pop']);
    });

    test('radii follow each spec', () {
      final SmartShapeForPreset azure = SmartTheme.shape(SmartPreset.azure);
      expect(azure.card, 16); // Finpay card 16
      expect(azure.field, 12); // Finpay field 12
      expect(azure.isPillButton, isTrue); // Finpay pill 28
      expect(azure.button, 28);

      final SmartShapeForPreset leaf = SmartTheme.shape(SmartPreset.leaf);
      expect(leaf.card, 24, reason: 'Leafora glass radius 24');

      final SmartShapeForPreset noir = SmartTheme.shape(SmartPreset.noir);
      expect(noir.card, inInclusiveRange(14, 18));
      expect(noir.field, inInclusiveRange(14, 18));

      expect(SmartTheme.shape(SmartPreset.pop).card, 20);
    });

    test('base tokens are ordered and expose ShapeBorders', () {
      expect(SmartShape.sm, lessThan(SmartShape.md));
      expect(SmartShape.md, lessThan(SmartShape.lg));
      expect(SmartShape.lg, lessThan(SmartShape.xl));
      expect(SmartShape.card, isA<ShapeBorder>());
      expect(SmartShape.button, isA<ShapeBorder>());
      expect(SmartShape.input, isA<ShapeBorder>());
    });

    test('palettes are distinct across presets', () {
      final Set<Color> primaries = <Color>{
        for (final SmartPreset preset in SmartPreset.values)
          SmartTheme.palette(preset, brightness: Brightness.light).primary,
      };
      expect(primaries, hasLength(4));
    });
  });

  group('type character', () {
    test('display roles use the tight 1.15 leading and w800 by default', () {
      final TextTheme t = SmartType.scale();
      expect(t.displayLarge!.height, 1.15);
      expect(t.headlineLarge!.height, 1.15);
      expect(t.displayLarge!.fontWeight, FontWeight.w800);
      expect(t.displayLarge!.letterSpacing, -0.5);
      expect(t.headlineMedium!.letterSpacing, -0.4);
    });

    test('noir headlines are w700 per the Unify spec', () {
      // noir is already dark()'s default preset — spelled out for clarity.
      final TextTheme t = SmartTheme.dark().textTheme;
      expect(t.headlineLarge!.fontWeight, FontWeight.w700);
    });

    test('body roles keep Bengali-safe leading', () {
      final TextTheme t = SmartType.scale();
      expect(t.bodyLarge!.height, greaterThanOrEqualTo(1.6));
      expect(t.bodyMedium!.height, greaterThanOrEqualTo(1.6));
      expect(t.labelSmall!.height, greaterThanOrEqualTo(1.45));
    });

    test('scale() multiplies sizes, clamps extremes, keeps height', () {
      final TextTheme normal = SmartType.scale();
      final TextTheme bigger = SmartType.scale(scale: 1.3);
      expect(bigger.bodyMedium!.fontSize,
          closeTo(normal.bodyMedium!.fontSize! * 1.3, 0.001));
      expect(bigger.bodyMedium!.height, normal.bodyMedium!.height);
      expect(SmartType.scale(scale: 9).bodyLarge!.fontSize,
          SmartType.scale(scale: 1.6).bodyLarge!.fontSize);
      expect(SmartType.scale(scale: 0.01).bodyLarge!.fontSize,
          SmartType.scale(scale: 0.8).bodyLarge!.fontSize);
    });

    test('leaf uses a serif display fallback when no fontFamily is given', () {
      final ThemeData theme = SmartTheme.light(preset: SmartPreset.leaf);
      expect(theme.textTheme.displayLarge!.fontFamilyFallback,
          <String>['Georgia', 'serif']);
      expect(theme.textTheme.bodyLarge!.fontFamilyFallback, isNull,
          reason: 'body copy must stay sans; serif is a display choice');
    });

    test('fontFamily override propagates and beats the serif fallback', () {
      final ThemeData theme = SmartTheme.light(
        preset: SmartPreset.leaf,
        fontFamily: 'Noto Sans Bengali',
      );
      expect(theme.textTheme.bodyLarge!.fontFamily, 'Noto Sans Bengali');
      expect(theme.textTheme.displayLarge!.fontFamily, 'Noto Sans Bengali');
      expect(theme.textTheme.displayLarge!.fontFamilyFallback, isNull);
      expect(theme.textTheme.labelSmall!.fontFamily, 'Noto Sans Bengali');
    });

    test('textScale reaches the theme textTheme', () {
      final ThemeData theme = SmartTheme.dark(textScale: 1.25);
      expect(theme.textTheme.bodyLarge!.fontSize,
          SmartType.scale(scale: 1.25).bodyLarge!.fontSize);
    });
  });
}
