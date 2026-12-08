// Widget tests for the four signature widgets: defaults and custom params, in
// both brightnesses and every preset. No goldens — these assert structure,
// text, token propagation and tap wiring.
// Same Flutter 3.22–3.50 compatibility note as lib/: see CHANGELOG.
// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:smart_design_kit/smart_design_kit.dart';

/// Pumps [child] inside a `SmartTheme`-driven `MaterialApp`.
Future<void> pumpThemed(
  WidgetTester tester,
  Widget child, {
  SmartPreset preset = SmartPreset.azure,
  Brightness brightness = Brightness.light,
  String? fontFamily,
}) async {
  final ThemeData theme = brightness == Brightness.light
      ? SmartTheme.light(preset: preset, fontFamily: fontFamily)
      : SmartTheme.dark(preset: preset, fontFamily: fontFamily);
  await tester.pumpWidget(
    MaterialApp(
      theme: theme,
      home: Scaffold(body: SingleChildScrollView(child: child)),
    ),
  );
  // MaterialApp animates theme changes (AnimatedTheme, ~200 ms). Without
  // settling, a second pumpThemed in the same test would still resolve tokens
  // from the *previous* preset mid-lerp.
  await tester.pumpAndSettle();
}

BoxDecoration decorationOf(WidgetTester tester, Finder finder) {
  final DecoratedBox box = tester.widget<DecoratedBox>(finder);
  return box.decoration as BoxDecoration;
}

void main() {
  group('SmartHeroHeader', () {
    testWidgets('renders title/subtitle and the preset gradient',
        (WidgetTester tester) async {
      await pumpThemed(
        tester,
        const SmartHeroHeader(
          title: 'খরচ ডায়েরি',
          subtitle: 'এই মাসের হিসাব',
        ),
      );

      expect(find.text('খরচ ডায়েরি'), findsOneWidget);
      expect(find.text('এই মাসের হিসাব'), findsOneWidget);

      final SmartPalette palette =
          SmartTheme.palette(SmartPreset.azure, brightness: Brightness.light);
      final BoxDecoration decoration =
          decorationOf(tester, find.byType(DecoratedBox).first);
      expect(decoration.gradient, isA<LinearGradient>());
      expect((decoration.gradient! as LinearGradient).colors,
          palette.heroGradient);
    });

    testWidgets('azure band paints the Finpay blue→periwinkle gradient',
        (WidgetTester tester) async {
      await pumpThemed(tester, const SmartHeroHeader(title: 'Finpay'));
      final LinearGradient g =
          decorationOf(tester, find.byType(DecoratedBox).first).gradient!
              as LinearGradient;
      expect(g.colors.first.toARGB32(), 0xFF3B5BFE);
      expect(g.colors.last.toARGB32(), 0xFF6D84FF);
    });

    testWidgets('apiece preset uses its own band treatment',
        (WidgetTester tester) async {
      for (final SmartPreset preset in SmartPreset.values) {
        for (final Brightness brightness in Brightness.values) {
          await pumpThemed(
            tester,
            const SmartHeroHeader(title: 'Band'),
            preset: preset,
            brightness: brightness,
          );
          expect(tester.takeException(), isNull,
              reason: '${preset.name}/${brightness.name}');
          expect(find.text('Band'), findsOneWidget);
        }
      }
    });

    testWidgets('leaf dark paints the Leafora glass card',
        (WidgetTester tester) async {
      await pumpThemed(
        tester,
        const SmartHeroHeader(title: 'Leafora'),
        preset: SmartPreset.leaf,
        brightness: Brightness.dark,
      );

      final SmartPalette palette =
          SmartTheme.palette(SmartPreset.leaf, brightness: Brightness.dark);
      final BoxDecoration decoration =
          decorationOf(tester, find.byType(DecoratedBox).first);
      expect(decoration.color, palette.glassFill);
      expect(decoration.border, isNotNull);
      expect(decoration.border!.top.color, palette.glassBorder);
      // Leafora glass radius is 24.
      expect(decoration.borderRadius,
          const BorderRadius.vertical(bottom: Radius.circular(24)));
    });

    testWidgets('noir dark adds a radial glow that can be disabled',
        (WidgetTester tester) async {
      await pumpThemed(
        tester,
        const SmartHeroHeader(title: 'Unify'),
        preset: SmartPreset.noir,
        brightness: Brightness.dark,
      );
      expect(find.byType(Stack), findsWidgets);

      await pumpThemed(
        tester,
        const SmartHeroHeader(title: 'Unify', showGlow: false),
        preset: SmartPreset.noir,
        brightness: Brightness.dark,
      );
      final Iterable<RadialGradient> radials = tester
          .widgetList<DecoratedBox>(find.byType(DecoratedBox))
          .map((DecoratedBox b) => b.decoration)
          .whereType<BoxDecoration>()
          .map((BoxDecoration d) => d.gradient)
          .whereType<RadialGradient>();
      expect(radials, isEmpty);
    });

    testWidgets('badge, leading, trailing and child render',
        (WidgetTester tester) async {
      await pumpThemed(
        tester,
        SmartHeroHeader(
          title: 'Profile',
          leading: const Icon(Icons.person),
          trailing: IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {},
          ),
          badge: const SmartBadge('Pro'),
          child: const Text('৳ ১২,৪০০'),
        ),
      );

      expect(find.byIcon(Icons.person), findsOneWidget);
      expect(find.byIcon(Icons.settings), findsOneWidget);
      expect(find.text('Pro'), findsOneWidget);
      expect(find.text('৳ ১২,৪০০'), findsOneWidget);
    });

    testWidgets('custom gradient and padding are honoured',
        (WidgetTester tester) async {
      await pumpThemed(
        tester,
        const SmartHeroHeader(
          title: 'Custom',
          gradient: <Color>[Color(0xFF000000), Color(0xFF111111)],
          padding: EdgeInsets.all(4),
        ),
      );

      final LinearGradient g =
          decorationOf(tester, find.byType(DecoratedBox).first).gradient!
              as LinearGradient;
      expect(g.colors, <Color>[const Color(0xFF000000), const Color(0xFF111111)]);
      final Padding padding = tester.widget<Padding>(
        find
            .descendant(
              of: find.byType(SmartHeroHeader),
              matching: find.byType(Padding),
            )
            .first,
      );
      expect(padding.padding, const EdgeInsets.all(4));
    });

    testWidgets('works in a plain MaterialApp without SmartTheme',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(home: Scaffold(body: SmartHeroHeader(title: 'Fallback'))),
      );
      expect(tester.takeException(), isNull);
      expect(find.text('Fallback'), findsOneWidget);
    });
  });

  group('SmartSectionTitle', () {
    testWidgets('renders title only by default', (WidgetTester tester) async {
      await pumpThemed(tester, const SmartSectionTitle(title: 'আজকের খরচ'));
      expect(find.text('আজকের খরচ'), findsOneWidget);
      expect(find.byType(Text), findsOneWidget);
    });

    testWidgets('subtitle, icon chip and trailing render',
        (WidgetTester tester) async {
      await pumpThemed(
        tester,
        SmartSectionTitle(
          title: 'সাম্প্রতিক',
          subtitle: 'শেষ ৭ দিন',
          icon: Icons.history,
          trailing: TextButton(onPressed: () {}, child: const Text('সব দেখুন')),
        ),
      );

      expect(find.text('সাম্প্রতিক'), findsOneWidget);
      expect(find.text('শেষ ৭ দিন'), findsOneWidget);
      expect(find.byIcon(Icons.history), findsOneWidget);
      expect(find.text('সব দেখুন'), findsOneWidget);
    });

    testWidgets('icon sits in a tinted chip using the preset tokens',
        (WidgetTester tester) async {
      await pumpThemed(
        tester,
        const SmartSectionTitle(title: 'Tinted', icon: Icons.bolt),
        preset: SmartPreset.pop,
      );
      final SmartPalette palette =
          SmartTheme.palette(SmartPreset.pop, brightness: Brightness.light);

      final Icon icon = tester.widget<Icon>(find.byIcon(Icons.bolt));
      expect(icon.color, palette.onPrimaryContainer);

      final Container chip = tester.widget<Container>(
        find
            .ancestor(of: find.byIcon(Icons.bolt), matching: find.byType(Container))
            .first,
      );
      expect((chip.decoration! as BoxDecoration).color,
          palette.primaryContainer);
    });
  });

  group('SmartStatTile', () {
    testWidgets('renders label and value', (WidgetTester tester) async {
      await pumpThemed(
        tester,
        const SmartStatTile(label: 'এই মাসের খরচ', value: '৳ ১২,৪০০'),
      );
      expect(find.text('এই মাসের খরচ'), findsOneWidget);
      expect(find.text('৳ ১২,৪০০'), findsOneWidget);
    });

    testWidgets('azure uses the 16px card radius and circular icon tint',
        (WidgetTester tester) async {
      await pumpThemed(
        tester,
        const SmartStatTile(label: 'In', value: '৳ ১', icon: Icons.add),
      );
      final SmartPalette palette =
          SmartTheme.palette(SmartPreset.azure, brightness: Brightness.light);

      final BoxDecoration decoration = decorationOf(
        tester,
        find
            .descendant(
              of: find.byType(SmartStatTile),
              matching: find.byType(DecoratedBox),
            )
            .first,
      );
      expect(decoration.borderRadius, BorderRadius.circular(16));

      final Container iconBox = tester.widget<Container>(
        find
            .ancestor(of: find.byIcon(Icons.add), matching: find.byType(Container))
            .first,
      );
      expect((iconBox.decoration! as BoxDecoration).shape, BoxShape.circle);
      expect((iconBox.decoration! as BoxDecoration).color,
          palette.primaryContainer);
    });

    testWidgets('pop uses 20px cards, noir 16px, leaf dark glass',
        (WidgetTester tester) async {
      Future<BorderRadius?> radiusFor(
          SmartPreset preset, Brightness brightness) async {
        await pumpThemed(
          tester,
          const SmartStatTile(label: 'X', value: '1'),
          preset: preset,
          brightness: brightness,
        );
        return decorationOf(
          tester,
          find
              .descendant(
                of: find.byType(SmartStatTile),
                matching: find.byType(DecoratedBox),
              )
              .first,
        ).borderRadius as BorderRadius?;
      }

      expect(await radiusFor(SmartPreset.pop, Brightness.light),
          BorderRadius.circular(20));
      expect(await radiusFor(SmartPreset.noir, Brightness.dark),
          BorderRadius.circular(16));
      expect(await radiusFor(SmartPreset.leaf, Brightness.dark),
          BorderRadius.circular(24));
    });

    testWidgets('gradient tile paints the preset CTA gradient',
        (WidgetTester tester) async {
      await pumpThemed(
        tester,
        const SmartStatTile(label: 'Paid', value: '৳ ৯৯', gradient: true),
      );
      final SmartPalette palette =
          SmartTheme.palette(SmartPreset.azure, brightness: Brightness.light);
      final BoxDecoration decoration =
          decorationOf(tester, find.byType(DecoratedBox).first);
      expect(decoration.gradient, isA<LinearGradient>());
      expect((decoration.gradient! as LinearGradient).colors,
          palette.ctaGradient);
    });

    testWidgets('caption and every tone render', (WidgetTester tester) async {
      for (final SmartStatTone tone in SmartStatTone.values) {
        await pumpThemed(
          tester,
          SmartStatTile(
            label: 'Streak',
            value: '১৪ দিন',
            icon: Icons.local_fire_department,
            tone: tone,
            caption: '+৩ এই সপ্তাহে',
          ),
        );
        expect(find.text('+৩ এই সপ্তাহে'), findsOneWidget);
        expect(find.byIcon(Icons.local_fire_department), findsOneWidget);
        expect(tester.takeException(), isNull, reason: 'tone ${tone.name}');
      }
    });

    testWidgets('onTap makes it tappable and fires once',
        (WidgetTester tester) async {
      int taps = 0;
      await pumpThemed(
        tester,
        SmartStatTile(label: 'Income', value: '৳ ৩,০০০', onTap: () => taps++),
      );
      expect(find.byType(InkWell), findsOneWidget);
      await tester.tap(find.byType(SmartStatTile));
      await tester.pumpAndSettle();
      expect(taps, 1);
    });

    testWidgets('no ink well when onTap is null', (WidgetTester tester) async {
      await pumpThemed(tester, const SmartStatTile(label: 'Static', value: '1'));
      expect(find.byType(InkWell), findsNothing);
    });
  });

  group('SmartBadge', () {
    testWidgets('renders its label with the primary tone by default',
        (WidgetTester tester) async {
      await pumpThemed(tester, const SmartBadge('নতুন'));
      expect(find.text('নতুন'), findsOneWidget);
      final SmartPalette palette =
          SmartTheme.palette(SmartPreset.azure, brightness: Brightness.light);
      expect(
        decorationOf(
          tester,
          find.descendant(
            of: find.byType(SmartBadge),
            matching: find.byType(DecoratedBox),
          ),
        ).color,
        palette.primaryContainer,
      );
    });

    testWidgets('cta tone uses the preset call-to-action colour',
        (WidgetTester tester) async {
      await pumpThemed(
        tester,
        const SmartBadge('৯৯+', tone: SmartBadgeTone.cta),
        preset: SmartPreset.pop,
      );
      final SmartPalette palette =
          SmartTheme.palette(SmartPreset.pop, brightness: Brightness.light);
      expect(
        decorationOf(
          tester,
          find.descendant(
            of: find.byType(SmartBadge),
            matching: find.byType(DecoratedBox),
          ),
        ).color,
        palette.cta,
      );
      expect(palette.cta.toARGB32(), 0xFFF97316, reason: 'spec pop orange');
    });

    testWidgets('size, icon and neutral tone are honoured',
        (WidgetTester tester) async {
      await pumpThemed(
        tester,
        const SmartBadge(
          '৩',
          tone: SmartBadgeTone.neutral,
          size: SmartBadgeSize.small,
          icon: Icons.notifications,
        ),
      );
      expect(find.byIcon(Icons.notifications), findsOneWidget);
      final SmartPalette palette =
          SmartTheme.palette(SmartPreset.azure, brightness: Brightness.light);
      expect(
        decorationOf(
          tester,
          find.descendant(
            of: find.byType(SmartBadge),
            matching: find.byType(DecoratedBox),
          ),
        ).color,
        palette.surfaceContainerHigh,
      );
    });
  });

  group('composition', () {
    testWidgets('a full themed screen renders in every preset and brightness',
        (WidgetTester tester) async {
      for (final SmartPreset preset in SmartPreset.values) {
        for (final Brightness brightness in Brightness.values) {
          await pumpThemed(
            tester,
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                SmartHeroHeader(
                  title: preset.label,
                  subtitle: brightness.name,
                  badge: const SmartBadge('Demo'),
                  trailing: IconButton(
                    icon: const Icon(Icons.more_horiz),
                    onPressed: () {},
                  ),
                  child: const Row(
                    children: <Widget>[
                      Expanded(
                        child: SmartStatTile(
                          label: 'In',
                          value: '৳ ১,০০০',
                          gradient: true,
                        ),
                      ),
                      SizedBox(width: 12),
                      Expanded(
                        child: SmartStatTile(
                          label: 'Out',
                          value: '৳ ৪০০',
                          tone: SmartStatTone.secondary,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                const SmartSectionTitle(
                  title: 'Recent',
                  subtitle: 'Last 7 days',
                  icon: Icons.history,
                ),
                const SmartStatTile(
                  label: 'Balance',
                  value: '৳ ৬০০',
                  icon: Icons.account_balance_wallet,
                  caption: 'updated today',
                ),
              ],
            ),
            preset: preset,
            brightness: brightness,
          );
          expect(tester.takeException(), isNull,
              reason: '${preset.name}/${brightness.name} threw during layout');
          expect(find.text('Recent'), findsOneWidget);
        }
      }
    });

    testWidgets('a list row renders with the themed list tile treatment',
        (WidgetTester tester) async {
      await pumpThemed(
        tester,
        ListTile(
          leading: const CircleAvatar(child: Icon(Icons.receipt)),
          title: const Text('চায়ের দোকান'),
          subtitle: const Text('আজ · ৳ ৪০'),
          trailing: const Icon(Icons.chevron_right),
          onTap: () {},
        ),
      );
      expect(find.text('চায়ের দোকান'), findsOneWidget);
      expect(find.byIcon(Icons.chevron_right), findsOneWidget);
    });

    testWidgets('text runs through the theme font', (WidgetTester tester) async {
      await pumpThemed(
        tester,
        const SmartSectionTitle(title: 'Font check'),
        fontFamily: 'Noto Sans Bengali',
      );
      final Text text = tester.widget<Text>(find.text('Font check'));
      expect(text.style?.fontFamily, isNotNull);
      expect(text.style?.fontSize, isNotNull);
    });
  });
}
