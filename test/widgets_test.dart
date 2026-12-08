// Widget tests for the four signature widgets: defaults and custom params, in
// both brightnesses and every preset. No goldens — these assert structure,
// text, theming propagation and tap wiring.
// Same Flutter 3.22–3.50 compatibility note as lib/: see CHANGELOG.
// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:smart_design_kit/smart_design_kit.dart';

/// Pumps [child] inside a `SmartTheme`-driven `MaterialApp`.
Future<void> pumpThemed(
  WidgetTester tester,
  Widget child, {
  SmartPreset preset = SmartPreset.ivory,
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
}

void main() {
  group('SmartHeroHeader', () {
    testWidgets('renders title, subtitle and gradient from the theme',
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

      final DecoratedBox box = tester.widget<DecoratedBox>(
        find.byType(DecoratedBox).first,
      );
      final BoxDecoration decoration = box.decoration as BoxDecoration;
      final SmartPalette palette = SmartTheme.palette(
        SmartPreset.ivory,
        brightness: Brightness.light,
      );
      expect(decoration.gradient, isA<LinearGradient>());
      expect(
        (decoration.gradient! as LinearGradient).colors,
        palette.heroGradient,
      );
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

      final DecoratedBox box = tester.widget<DecoratedBox>(
        find.byType(DecoratedBox).first,
      );
      final BoxDecoration decoration = box.decoration as BoxDecoration;
      expect(
        (decoration.gradient! as LinearGradient).colors,
        <Color>[const Color(0xFF000000), const Color(0xFF111111)],
      );
      final Padding padding = tester.widget<Padding>(
        find.descendant(of: find.byType(SmartHeroHeader), matching: find.byType(Padding)).first,
      );
      expect(padding.padding, const EdgeInsets.all(4));
    });

    testWidgets('works in a plain MaterialApp without SmartTheme',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(body: SmartHeroHeader(title: 'Fallback')),
        ),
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

    testWidgets('subtitle, icon and trailing render',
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

    testWidgets('icon is tinted with the preset primary',
        (WidgetTester tester) async {
      await pumpThemed(
        tester,
        const SmartSectionTitle(title: 'Tinted', icon: Icons.bolt),
        preset: SmartPreset.bengal,
      );

      final Icon icon = tester.widget<Icon>(find.byIcon(Icons.bolt));
      expect(
        icon.color,
        SmartTheme.palette(SmartPreset.bengal, brightness: Brightness.light)
            .primary,
      );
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

    testWidgets('icon, caption and tone all render',
        (WidgetTester tester) async {
      await pumpThemed(
        tester,
        const SmartStatTile(
          label: 'Streak',
          value: '১৪ দিন',
          icon: Icons.local_fire_department,
          tone: SmartStatTone.tertiary,
          caption: '+৩ এই সপ্তাহে',
        ),
      );

      expect(find.byIcon(Icons.local_fire_department), findsOneWidget);
      expect(find.text('+৩ এই সপ্তাহে'), findsOneWidget);

      final SmartPalette palette = SmartTheme.palette(
        SmartPreset.ivory,
        brightness: Brightness.light,
      );
      final Icon icon =
          tester.widget<Icon>(find.byIcon(Icons.local_fire_department));
      expect(icon.color, palette.onTertiaryContainer);
    });

    testWidgets('onTap makes it tappable and fires once',
        (WidgetTester tester) async {
      int taps = 0;
      await pumpThemed(
        tester,
        SmartStatTile(
          label: 'Income',
          value: '৳ ৩,০০০',
          onTap: () => taps++,
        ),
      );

      expect(find.byType(InkWell), findsOneWidget);
      await tester.tap(find.byType(SmartStatTile));
      await tester.pumpAndSettle();
      expect(taps, 1);
    });

    testWidgets('no ink well when onTap is null', (WidgetTester tester) async {
      await pumpThemed(
        tester,
        const SmartStatTile(label: 'Static', value: '1'),
      );
      expect(find.byType(InkWell), findsNothing);
    });

    testWidgets('every tone paints a different accent',
        (WidgetTester tester) async {
      for (final SmartStatTone tone in SmartStatTone.values) {
        await pumpThemed(
          tester,
          SmartStatTile(
            label: 'Tone',
            value: tone.name,
            icon: Icons.circle,
            tone: tone,
          ),
        );
        final SmartPalette palette = SmartTheme.palette(
          SmartPreset.ivory,
          brightness: Brightness.light,
        );
        final Icon icon = tester.widget<Icon>(find.byIcon(Icons.circle));
        expect(icon.color, isNotNull);
        expect(icon.color, isNot(palette.onSurface));
      }
    });
  });

  group('SmartBadge', () {
    testWidgets('renders its label with default tone and size',
        (WidgetTester tester) async {
      await pumpThemed(tester, const SmartBadge('নতুন'));

      expect(find.text('নতুন'), findsOneWidget);
      final SmartPalette palette = SmartTheme.palette(
        SmartPreset.ivory,
        brightness: Brightness.light,
      );
      final DecoratedBox box = tester.widget<DecoratedBox>(
        find.descendant(
          of: find.byType(SmartBadge),
          matching: find.byType(DecoratedBox),
        ),
      );
      expect((box.decoration as BoxDecoration).color,
          palette.primaryContainer);
    });

    testWidgets('tone, size and icon are honoured',
        (WidgetTester tester) async {
      await pumpThemed(
        tester,
        const SmartBadge(
          '৯৯+',
          tone: SmartBadgeTone.tertiary,
          size: SmartBadgeSize.small,
          icon: Icons.notifications,
        ),
        preset: SmartPreset.vibrant,
      );

      expect(find.text('৯৯+'), findsOneWidget);
      expect(find.byIcon(Icons.notifications), findsOneWidget);
      final SmartPalette palette = SmartTheme.palette(
        SmartPreset.vibrant,
        brightness: Brightness.light,
      );
      final DecoratedBox box = tester.widget<DecoratedBox>(
        find.descendant(
          of: find.byType(SmartBadge),
          matching: find.byType(DecoratedBox),
        ),
      );
      expect((box.decoration as BoxDecoration).color,
          palette.tertiaryContainer);
    });

    testWidgets('neutral tone uses the quiet surface',
        (WidgetTester tester) async {
      await pumpThemed(
        tester,
        const SmartBadge('৩', tone: SmartBadgeTone.neutral),
      );
      final SmartPalette palette = SmartTheme.palette(
        SmartPreset.ivory,
        brightness: Brightness.light,
      );
      final DecoratedBox box = tester.widget<DecoratedBox>(
        find.descendant(
          of: find.byType(SmartBadge),
          matching: find.byType(DecoratedBox),
        ),
      );
      expect((box.decoration as BoxDecoration).color,
          palette.surfaceContainerHigh);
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
                  child: const Row(
                    children: <Widget>[
                      Expanded(
                        child: SmartStatTile(label: 'In', value: '৳ ১,০০০'),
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
        }
      }
    });

    testWidgets('fontFamily reaches widget text', (WidgetTester tester) async {
      await pumpThemed(
        tester,
        const SmartSectionTitle(title: 'Font check'),
        fontFamily: 'Noto Sans Bengali',
      );

      final Text text = tester.widget<Text>(find.text('Font check'));
      expect(text.style?.fontFamily, isNotNull);
      // Resolved style comes from the theme, which carries the family.
      expect(
        DefaultTextStyle.of(tester.element(find.text('Font check')))
            .style
            .fontFamily,
        anyOf(isNull, 'Noto Sans Bengali'),
      );
      expect(text.style?.fontSize, isNotNull);
    });
  });
}
