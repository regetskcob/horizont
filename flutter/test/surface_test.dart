import 'dart:math' as math;

import 'package:flutter_test/flutter_test.dart';
import 'package:horizont/horizont.dart';
import 'package:material_ui/material_ui.dart';

ThemeData _theme(
  HorizontStyle style, {
  Brightness brightness = Brightness.light,
  HorizontDensity density = HorizontDensity.touch,
  HorizontProduct product = HorizontProduct.kalkarKompakt,
}) => buildHorizontTheme(product, brightness, density: density, style: style);

Future<void> _show(
  WidgetTester tester,
  Widget child, {
  HorizontStyle style = HorizontStyle.lifted,
  Brightness brightness = Brightness.light,
  bool highContrast = false,
}) => tester.pumpWidget(
  MaterialApp(
    theme: _theme(style, brightness: brightness),
    themeAnimationStyle: AnimationStyle.noAnimation,
    home: MediaQuery(
      data: MediaQueryData(highContrast: highContrast),
      child: Scaffold(body: child),
    ),
  ),
);

/// The Material that [HorizontCard] clips.
Material _paper(WidgetTester tester) => tester.widget<Material>(
  find
      .descendant(
        of: find.byType(HorizontCard),
        matching: find.byType(Material),
      )
      .first,
);

BorderSide _side(WidgetTester tester) =>
    (_paper(tester).shape! as RoundedRectangleBorder).side;

final _shadow = find.byWidgetPredicate(
  (w) =>
      w is DecoratedBox &&
      w.decoration is ShapeDecoration &&
      (w.decoration as ShapeDecoration).shape is HorizontLiftedBorder,
);

double _contrast(Color a, Color b) {
  final (la, lb) = (a.computeLuminance(), b.computeLuminance());
  return (math.max(la, lb) + 0.05) / (math.min(la, lb) + 0.05);
}

void main() {
  group('lifted theme', () {
    test('builds on the soft one: its colours, its Kennung', () {
      final lifted = _theme(
        HorizontStyle.lifted,
        product: HorizontProduct.knx,
        brightness: Brightness.dark,
      ).extension<HorizontTheme>()!;
      final soft = _theme(
        HorizontStyle.soft,
        product: HorizontProduct.knx,
        brightness: Brightness.dark,
      ).extension<HorizontTheme>()!;
      expect(lifted.lifted, isTrue);
      expect(lifted.soft, isTrue);
      expect(soft.lifted, isFalse);
      expect(lifted.colors.bg, soft.colors.bg);
      expect(lifted.kennung, soft.kennung);
    });

    test('lifts what floats, only in this style', () {
      for (final style in HorizontStyle.values) {
        final theme = _theme(style);
        for (final shape in [
          theme.cardTheme.shape,
          theme.dialogTheme.shape,
          theme.popupMenuTheme.shape,
        ]) {
          expect(
            shape is HorizontLiftedBorder,
            style == HorizontStyle.lifted,
            reason: style.name,
          );
        }
      }
    });

    test(
      'buttons are capsules, fields are not, on touch and with a pointer',
      () {
        for (final density in HorizontDensity.values) {
          final theme = _theme(HorizontStyle.lifted, density: density);
          for (final style in [
            theme.filledButtonTheme.style,
            theme.outlinedButtonTheme.style,
            theme.textButtonTheme.style,
            theme.segmentedButtonTheme.style,
          ]) {
            expect(style!.shape!.resolve({}), isA<StadiumBorder>());
          }
          final ext = theme.extension<HorizontTheme>()!;
          final radius = ext.controlRadius.topLeft.x;
          expect(radius, lessThan(ext.controlHeight / 2 * 0.7));
          for (final input in [
            theme.inputDecorationTheme,
            theme.dropdownMenuTheme.inputDecorationTheme!,
          ]) {
            final field = input.enabledBorder! as OutlineInputBorder;
            expect(field.borderRadius, ext.controlRadius);
          }
        }
      },
    );

    test('words and signs stay readable on the tinted grounds', () {
      for (final product in HorizontProduct.values) {
        for (final brightness in Brightness.values) {
          final c = HorizontColors.resolve(
            product,
            brightness,
            style: HorizontStyle.lifted,
          );
          for (final paper in [c.bg, c.surface]) {
            final tint = Color.alphaBlend(
              c.accentText.withValues(alpha: HzLifted.tintAlpha),
              paper,
            );
            final where = '${product.name} ${brightness.name}';
            // The word of a quiet button, the cross of the close button.
            expect(
              _contrast(c.text, tint),
              greaterThanOrEqualTo(4.5),
              reason: where,
            );
            expect(
              _contrast(c.accentText, tint),
              greaterThanOrEqualTo(3),
              reason: where,
            );
          }
        }
      }
    });
  });

  group('card', () {
    testWidgets('follows the style: outlined, or lifted', (tester) async {
      for (final (style, radius) in [
        (HorizontStyle.standard, HzRadius.r10),
        (HorizontStyle.soft, HzSoft.card),
        (HorizontStyle.lifted, HzLifted.card),
      ]) {
        await _show(tester, const HorizontCard(child: Text('x')), style: style);
        final lifted = style == HorizontStyle.lifted;
        expect(
          (_paper(tester).shape! as RoundedRectangleBorder).borderRadius,
          BorderRadius.circular(radius),
        );
        expect(_shadow, lifted ? findsOneWidget : findsNothing);
        expect(_side(tester) == BorderSide.none, lifted, reason: style.name);
      }
    });

    testWidgets('has an edge at night and with more contrast', (tester) async {
      Future<BorderSide> side(Brightness brightness, bool highContrast) async {
        await _show(
          tester,
          const HorizontCard(child: Text('x')),
          brightness: brightness,
          highContrast: highContrast,
        );
        return _side(tester);
      }

      final light = _theme(
        HorizontStyle.lifted,
      ).extension<HorizontTheme>()!.colors;
      expect(await side(Brightness.light, false), BorderSide.none);
      expect((await side(Brightness.dark, false)).style, BorderStyle.solid);
      expect((await side(Brightness.light, true)).color, light.lineStrong);
    });

    testWidgets('chosen it is tinted, with more contrast lined too', (
      tester,
    ) async {
      final c = _theme(HorizontStyle.lifted).extension<HorizontTheme>()!.colors;
      for (final more in [false, true]) {
        await _show(
          tester,
          HorizontSelectableCard(
            selected: true,
            onTap: () {},
            child: const Text('x'),
          ),
          highContrast: more,
        );
        expect(_paper(tester).color, c.accentTint);
        expect(
          _side(tester),
          more
              ? BorderSide(color: c.accent, width: HzLine.selection)
              : BorderSide.none,
        );
      }
    });

    testWidgets('a mark is drawn in every style', (tester) async {
      for (final style in HorizontStyle.values) {
        const mark = Color(0xFFAA0000);
        await _show(
          tester,
          const HorizontCard(mark: mark, selected: true, child: Text('x')),
          style: style,
        );
        expect(_side(tester).color, mark, reason: style.name);
      }
    });

    testWidgets('the shadow lies outside what the card clips', (tester) async {
      await _show(tester, const HorizontCard(child: Text('x')));
      expect(_paper(tester).clipBehavior, Clip.antiAlias);
      expect(_paper(tester).shape, isNot(isA<HorizontLiftedBorder>()));
    });

    test('the shadow stays between two lifted shapes', () {
      const a = HorizontLiftedBorder(
        borderRadius: BorderRadius.all(Radius.circular(10)),
      );
      const b = HorizontLiftedBorder(
        borderRadius: BorderRadius.all(Radius.circular(20)),
        side: BorderSide(width: 2),
      );
      final middle = ShapeBorder.lerp(a, b, 0.5);
      expect(
        middle,
        isA<HorizontLiftedBorder>().having(
          (s) => s.borderRadius,
          'borderRadius',
          BorderRadius.circular(15),
        ),
      );
    });
  });

  testWidgets('a section title is a heading in the accent, with its count', (
    tester,
  ) async {
    final handle = tester.ensureSemantics();
    await _show(tester, const HorizontSectionHeader('Termine', count: 3));
    expect(find.byType(Kennung), findsNothing);
    final title = find.textContaining('Termine', findRichText: true);
    expect(
      tester.widget<RichText>(title).text.style!.color,
      _theme(
        HorizontStyle.lifted,
      ).extension<HorizontTheme>()!.colors.accentText,
    );
    expect(
      tester.getSemantics(title),
      isSemantics(isHeader: true, label: 'Termine  3'),
    );
    handle.dispose();
  });

  group('sheet', () {
    testWidgets('closes with the round button in every style', (tester) async {
      for (final style in HorizontStyle.values) {
        await _show(
          tester,
          Builder(
            builder: (context) => TextButton(
              onPressed: () => showHorizontSheet<void>(
                context: context,
                builder: (_) => const Text('inside'),
              ),
              child: const Text('open'),
            ),
          ),
          style: style,
        );
        await tester.tap(find.text('open'));
        await tester.pumpAndSettle();
        expect(find.text('inside'), findsOneWidget);
        expect(
          tester.getSize(find.byType(HorizontCloseButton)).shortestSide,
          greaterThanOrEqualTo(HzSize.touch),
        );
        expect(find.byTooltip('Close'), findsOneWidget);
        await tester.tap(find.byType(HorizontCloseButton));
        await tester.pumpAndSettle();
        expect(find.text('inside'), findsNothing, reason: style.name);
      }
    });

    testWidgets('gives back what it was closed with', (tester) async {
      String? result;
      await _show(
        tester,
        Builder(
          builder: (context) => TextButton(
            onPressed: () async => result = await showHorizontSheet<String>(
              context: context,
              builder: (sheet) => TextButton(
                onPressed: () => Navigator.pop(sheet, 'Kalkar'),
                child: const Text('choose'),
              ),
            ),
            child: const Text('open'),
          ),
        ),
      );
      await tester.tap(find.text('open'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('choose'));
      await tester.pumpAndSettle();
      expect(result, 'Kalkar');
    });
  });
}
