import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:horizont/horizont.dart';
import 'package:material_ui/material_ui.dart';

Widget _app(
  Widget child, {
  HorizontDensity? density,
  TargetPlatform? platform,
  HorizontProduct product = HorizontProduct.kalkarKompakt,
  HorizontStyle style = HorizontStyle.soft,
}) => MaterialApp(
  theme: buildHorizontTheme(
    product,
    Brightness.light,
    density: density,
    platform: platform,
    style: style,
  ),
  home: Scaffold(body: child),
);

double _baseline(WidgetTester tester, String text) {
  final paragraph = tester.renderObject<RenderParagraph>(
    find.descendant(of: find.text(text), matching: find.byType(RichText)),
  );
  final painter = TextPainter(
    text: paragraph.text,
    textDirection: TextDirection.ltr,
  )..layout();
  final y =
      paragraph.localToGlobal(Offset.zero).dy +
      painter.computeDistanceToActualBaseline(TextBaseline.alphabetic);
  painter.dispose();
  return y;
}

void main() {
  group('fact', () {
    testWidgets(
      'term and value stand on one baseline, the term column is fixed',
      (tester) async {
        await tester.pumpWidget(
          _app(
            const Column(
              children: [
                HorizontFact(term: 'Adresse', value: '1.1.12', measured: true),
                HorizontFact(
                  term: 'Ortsteil mit langem Namen',
                  value: 'Grieth',
                ),
              ],
            ),
          ),
        );
        final a = tester.getTopLeft(find.text('1.1.12'));
        final b = tester.getTopLeft(find.text('Grieth'));
        expect(
          a.dx,
          b.dx,
          reason: 'values under each other start in one place',
        );
        expect(a.dx, HzSize.factTerm);
        expect(
          _baseline(tester, 'Adresse'),
          closeTo(_baseline(tester, '1.1.12'), 0.5),
        );
      },
    );

    testWidgets('a measured value is mono, a named one is not', (tester) async {
      await tester.pumpWidget(
        _app(
          const Column(
            children: [
              HorizontFact(term: 'Zeit', value: '12:04', measured: true),
              HorizontFact(term: 'Name', value: 'Rathaus'),
            ],
          ),
        ),
      );
      expect(
        tester.widget<Text>(find.text('12:04')).style!.fontFamily,
        contains(HzFont.mono),
      );
      expect(
        tester.widget<Text>(find.text('Rathaus')).style!.fontFamily,
        contains(HzFont.sans),
      );
    });

    testWidgets('in a narrow column the value goes under the term', (
      tester,
    ) async {
      await tester.pumpWidget(
        _app(
          const SizedBox(
            width: 200,
            child: HorizontFact(term: 'Adresse', value: 'Markt 20'),
          ),
        ),
      );
      expect(
        tester.getTopLeft(find.text('Markt 20')).dy,
        greaterThan(tester.getBottomLeft(find.text('Adresse')).dy - 0.5),
      );
    });

    testWidgets('a link carries an arrow and is read as a link', (
      tester,
    ) async {
      final handle = tester.ensureSemantics();
      var tapped = false;
      await tester.pumpWidget(
        _app(
          HorizontFact(
            term: 'Web',
            value: 'kalkar.de',
            external: true,
            onTap: () => tapped = true,
          ),
        ),
      );
      expect(find.byIcon(HorizontSymbols.openInNew), findsOneWidget);
      expect(
        tester.getSemantics(find.byType(InkWell)),
        isSemantics(isLink: true),
      );
      await tester.tap(find.text('kalkar.de'));
      expect(tapped, isTrue);
      handle.dispose();
    });
  });

  testWidgets('a title is a Kennung over a header', (tester) async {
    final handle = tester.ensureSemantics();
    await tester.pumpWidget(
      _app(const HorizontTitle(kennung: 'Rathaus', title: 'Öffnungszeiten')),
    );
    expect(find.text('Rathaus'), findsOneWidget);
    expect(
      tester.getSemantics(find.text('Öffnungszeiten')),
      isSemantics(isHeader: true),
    );
    handle.dispose();
  });

  group('selection', () {
    testWidgets('soft: a chosen row has the tint alone', (tester) async {
      final handle = tester.ensureSemantics();
      await tester.pumpWidget(
        _app(const HorizontSelectable(selected: true, child: Text('Linie 1'))),
      );
      final ink = tester.widget<Ink>(
        find.ancestor(of: find.text('Linie 1'), matching: find.byType(Ink)),
      );
      final decoration = ink.decoration! as BoxDecoration;
      final colors = HorizontTheme.of(
        tester.element(find.text('Linie 1')),
      ).colors;
      expect(decoration.color, colors.accentTint);
      expect((decoration.border! as BorderDirectional).start, BorderSide.none);
      expect(
        tester.getSemantics(find.byType(HorizontSelectable)),
        isSemantics(isSelected: true),
      );
      handle.dispose();
    });

    testWidgets(
      'standard: a chosen row has the tint and the line at the start',
      (tester) async {
        final handle = tester.ensureSemantics();
        await tester.pumpWidget(
          _app(
            const HorizontSelectable(selected: true, child: Text('Linie 1')),
            style: HorizontStyle.standard,
          ),
        );
        final ink = tester.widget<Ink>(
          find.ancestor(of: find.text('Linie 1'), matching: find.byType(Ink)),
        );
        final decoration = ink.decoration! as BoxDecoration;
        final colors = HorizontTheme.of(
          tester.element(find.text('Linie 1')),
        ).colors;
        expect(decoration.color, colors.accentTint);
        final border = decoration.border! as BorderDirectional;
        expect(border.start.width, HzLine.selection);
        expect(border.start.color, colors.accent);
        expect(
          tester.getSemantics(find.byType(HorizontSelectable)),
          isSemantics(isSelected: true),
        );
        handle.dispose();
      },
    );

    testWidgets('an unchosen row keeps the room of the line', (tester) async {
      await tester.pumpWidget(
        _app(
          const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              HorizontSelectable(selected: true, child: Text('a')),
              HorizontSelectable(selected: false, child: Text('b')),
            ],
          ),
        ),
      );
      expect(
        tester.getTopLeft(find.text('a')).dx,
        tester.getTopLeft(find.text('b')).dx,
      );
    });
  });

  group('primary action', () {
    const action = HorizontPrimaryAction(
      icon: HorizontSymbols.add,
      label: 'Melden',
      onPressed: null,
    );

    Widget scaffold({HorizontDensity? density, double width = 390}) =>
        MediaQuery(
          data: MediaQueryData(size: Size(width, 800)),
          child: MaterialApp(
            theme: buildHorizontTheme(
              HorizontProduct.kalkarKompakt,
              Brightness.light,
              density: density,
            ),
            home: Builder(
              builder: (context) => Scaffold(
                appBar: AppBar(actions: action.toolbar(context)),
                floatingActionButton: action.fab(context),
              ),
            ),
          ),
        );

    testWidgets('on a phone the FAB carries the word', (tester) async {
      await tester.pumpWidget(scaffold(density: HorizontDensity.touch));
      expect(find.byType(FloatingActionButton), findsOneWidget);
      expect(find.text('Melden'), findsOneWidget);
      expect(find.byType(FilledButton), findsNothing);
    });

    testWidgets('compact is the square with symbol and tooltip', (
      tester,
    ) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: buildHorizontTheme(
            HorizontProduct.kalkarKompakt,
            Brightness.light,
            density: HorizontDensity.touch,
          ),
          home: Builder(
            builder: (context) => Scaffold(
              floatingActionButton: action.fab(context, compact: true),
            ),
          ),
        ),
      );
      expect(find.text('Melden'), findsNothing);
      expect(find.byTooltip('Melden'), findsOneWidget);
    });

    testWidgets('from 600 the FAB carries the word', (tester) async {
      tester.view.physicalSize = const Size(800, 1000);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(
        scaffold(density: HorizontDensity.touch, width: 800),
      );
      expect(find.text('Melden'), findsOneWidget);
    });

    testWidgets('with a pointer in the toolbar, no FAB', (tester) async {
      await tester.pumpWidget(scaffold(density: HorizontDensity.pointer));
      expect(find.byType(FloatingActionButton), findsNothing);
      expect(find.text('Melden'), findsOneWidget);
    });
  });

  testWidgets('sheet actions take the platform words and the accent saves', (
    tester,
  ) async {
    var saved = false;
    await tester.pumpWidget(
      _app(HorizontSheetActions(onSave: () => saved = true)),
    );
    expect(find.text('Cancel'), findsOneWidget);
    await tester.tap(find.widgetWithText(FilledButton, 'Save'));
    expect(saved, isTrue);
    await tester.pumpWidget(
      _app(HorizontSheetActions(onSave: () {}, saving: true)),
    );
    expect(
      tester.widget<FilledButton>(find.byType(FilledButton)).onPressed,
      isNull,
    );
  });

  testWidgets('a folding section head says whether it is open', (tester) async {
    final handle = tester.ensureSemantics();
    var toggled = false;
    await tester.pumpWidget(
      _app(
        HorizontSectionHeader(
          'Abfall',
          count: 3,
          collapsed: true,
          onToggle: () => toggled = true,
        ),
      ),
    );
    expect(find.byIcon(HorizontSymbols.expandMore), findsOneWidget);
    expect(
      tester.getSemantics(find.byType(InkWell)),
      isSemantics(hasExpandedState: true, isExpanded: false),
    );
    await tester.tap(find.byType(HorizontSectionHeader));
    expect(toggled, isTrue);
    handle.dispose();
  });

  testWidgets('a failure hint shows the state glyph in its colour', (
    tester,
  ) async {
    await tester.pumpWidget(
      _app(
        const HorizontEmptyHint(
          text: 'Keine Verbindung',
          status: HorizontStatus.critical,
        ),
      ),
    );
    final icon = tester.widget<Icon>(find.byIcon(HorizontStatus.critical.icon));
    final colors = HorizontTheme.of(tester.element(find.byType(Icon))).colors;
    expect(icon.color, colors.critical);
  });

  testWidgets('a message with a state carries its glyph', (tester) async {
    await tester.pumpWidget(
      _app(
        Builder(
          builder: (context) => TextButton(
            onPressed: () => showHorizontMessage(
              context,
              'Gesichert',
              status: HorizontStatus.positive,
            ),
            child: const Text('los'),
          ),
        ),
      ),
    );
    await tester.tap(find.text('los'));
    await tester.pump();
    expect(find.text('Gesichert'), findsOneWidget);
    expect(find.byIcon(HorizontStatus.positive.icon), findsOneWidget);
  });

  for (final (platform, symbol) in [
    (TargetPlatform.iOS, HorizontSymbols.chevronLeft),
    (TargetPlatform.android, HorizontSymbols.arrowBack),
  ]) {
    testWidgets('the back button on ${platform.name} uses Horizont symbols', (
      tester,
    ) async {
      await tester.pumpWidget(_app(const BackButton(), platform: platform));
      expect(find.byIcon(symbol), findsOneWidget);
    });
  }

  testWidgets('the title bar grows with the text size', (tester) async {
    late double normal;
    late double large;
    await tester.pumpWidget(
      _app(
        Builder(
          builder: (context) {
            normal = HorizontTitle.toolbarHeight(context);
            return const SizedBox();
          },
        ),
        density: HorizontDensity.touch,
      ),
    );
    await tester.pumpWidget(
      MediaQuery(
        data: const MediaQueryData(textScaler: TextScaler.linear(2)),
        child: _app(
          Builder(
            builder: (context) {
              large = HorizontTitle.toolbarHeight(context);
              return const SizedBox();
            },
          ),
          density: HorizontDensity.touch,
        ),
      ),
    );
    expect(normal, greaterThanOrEqualTo(56));
    expect(large, greaterThan(normal));
  });

  test('more and share follow the platform', () {
    expect(horizontMoreSymbol(TargetPlatform.iOS), HorizontSymbols.moreHoriz);
    expect(
      horizontMoreSymbol(TargetPlatform.android),
      HorizontSymbols.moreVert,
    );
    expect(horizontShareSymbol(TargetPlatform.macOS), HorizontSymbols.iosShare);
    expect(horizontShareSymbol(TargetPlatform.windows), HorizontSymbols.share);
  });

  testWidgets('a bottom selection keeps the row at its height in both styles', (
    tester,
  ) async {
    for (final style in HorizontStyle.values) {
      await tester.pumpWidget(
        _app(
          const Align(
            alignment: Alignment.topLeft,
            child: HorizontSelectable(
              selected: true,
              edge: HorizontSelectionEdge.bottom,
              alignment: null,
              child: Text('Karte'),
            ),
          ),
          density: HorizontDensity.touch,
          style: style,
        ),
      );
      final size = tester.getSize(find.byType(HorizontSelectable));
      expect(size.height, HzSize.touch, reason: style.name);
      expect(
        size.width,
        lessThan(200),
        reason: 'without alignment it shrink-wraps',
      );
    }
  });

  group('sidebar', () {
    Widget sidebar() => Row(
      children: [
        HorizontSidebar(
          footer: HorizontSidebarItem(
            icon: HorizontSymbols.settings,
            label: 'Einstellungen',
            onTap: () {},
          ),
          children: [
            HorizontSidebarItem(
              icon: HorizontSymbols.today,
              label: 'Heute',
              count: '4',
              selected: true,
              onTap: () {},
            ),
            const HorizontSidebarLabel('Quellen', count: 2),
            HorizontSidebarItem(
              icon: HorizontSymbols.rssFeed,
              label: 'regetskcob',
              indent: 1,
              onTap: () {},
            ),
            const HorizontSidebarItem(
              icon: HorizontSymbols.block,
              label: 'Gesperrt',
            ),
          ],
        ),
        const Expanded(child: SizedBox()),
      ],
    );

    testWidgets(
      'soft: inset rows, the chosen one tinted and rounded, no line',
      (tester) async {
        final handle = tester.ensureSemantics();
        await tester.pumpWidget(
          _app(sidebar(), density: HorizontDensity.touch),
        );
        final hz = HorizontTheme.of(tester.element(find.text('Heute')));
        final chosen = tester.widget<Material>(
          find
              .ancestor(of: find.text('Heute'), matching: find.byType(Material))
              .first,
        );
        expect(chosen.color, hz.colors.accentTint);
        expect(
          chosen.borderRadius,
          const BorderRadius.all(Radius.circular(HzSoft.row)),
        );
        expect(
          tester.getTopLeft(find.byType(InkWell).first).dx,
          HzSpace.s8,
          reason: 'rows are inset',
        );
        expect(
          tester.getSize(find.byType(InkWell).first).height,
          greaterThanOrEqualTo(HzSize.touch),
        );
        expect(
          tester.widget<Text>(find.text('Heute')).style!.color,
          hz.colors.accentText,
        );
        expect(
          tester.widget<Text>(find.text('regetskcob')).style!.color,
          hz.colors.textMuted,
        );
        expect(
          tester.widget<Text>(find.text('4')).style!.fontFamily,
          contains(HzFont.sans),
        );
        expect(
          tester.getTopLeft(find.text('regetskcob')).dx,
          greaterThan(tester.getTopLeft(find.text('Heute')).dx),
          reason: 'indented one step',
        );
        expect(find.text('Quellen'), findsOneWidget);
        expect(find.text(' · 2'), findsOneWidget);
        expect(
          tester.getSemantics(find.text('Heute')),
          isSemantics(isSelected: true, isButton: true),
        );
        handle.dispose();
      },
    );

    testWidgets(
      'standard: sunken ground, 2 px at the start of the chosen row',
      (tester) async {
        await tester.pumpWidget(_app(sidebar(), style: HorizontStyle.standard));
        final hz = HorizontTheme.of(tester.element(find.text('Heute')));
        final ground = tester.widget<Container>(
          find
              .descendant(
                of: find.byType(HorizontSidebar),
                matching: find.byType(Container),
              )
              .first,
        );
        expect((ground.decoration! as BoxDecoration).color, hz.colors.sunken);
        final row = tester.widget<Container>(
          find
              .ancestor(
                of: find.text('Heute'),
                matching: find.byType(Container),
              )
              .first,
        );
        final border =
            (row.decoration! as BoxDecoration).border! as BorderDirectional;
        expect(border.start.width, HzLine.selection);
        expect(border.start.color, hz.colors.accent);
        expect(
          tester.widget<Text>(find.text('4')).style!.fontFamily,
          contains(HzFont.mono),
        );
      },
    );

    testWidgets('the rail builds on the sidebar', (tester) async {
      await tester.pumpWidget(
        _app(
          Row(
            children: [
              HorizontRail(
                destinations: const [
                  HorizontDestination(
                    icon: HorizontSymbols.today,
                    label: 'Heute',
                    badge: '4',
                  ),
                  HorizontDestination(
                    icon: HorizontSymbols.archive,
                    label: 'Archiv',
                  ),
                ],
                selectedIndex: 0,
                onSelected: (_) {},
              ),
            ],
          ),
        ),
      );
      expect(find.byType(HorizontSidebar), findsOneWidget);
      expect(find.byType(HorizontSidebarItem), findsNWidgets(2));
      expect(find.text('4'), findsOneWidget);
    });
  });

  testWidgets('a folding head is at least the touch target high', (
    tester,
  ) async {
    await tester.pumpWidget(
      _app(
        Align(
          alignment: Alignment.topLeft,
          child: HorizontSectionHeader('Abfall', onToggle: () {}),
        ),
        density: HorizontDensity.touch,
      ),
    );
    expect(
      tester.getSize(find.byType(InkWell)).height,
      greaterThanOrEqualTo(HzSize.touch),
    );
  });

  testWidgets('a notice has the tint, the glyph and the words', (tester) async {
    await tester.pumpWidget(
      _app(
        const HorizontNotice(
          HorizontStatus.warning,
          child: Text('Nicht umkehrbar'),
        ),
      ),
    );
    final colors = HorizontTheme.of(
      tester.element(find.text('Nicht umkehrbar')),
    ).colors;
    final ink = tester.widget<Ink>(find.byType(Ink));
    expect((ink.decoration! as BoxDecoration).color, colors.warningTint);
    expect(find.byIcon(HorizontStatus.warning.icon), findsOneWidget);
  });

  testWidgets(
    'a notice is as round as a card in the soft style, like a field in the standard one',
    (tester) async {
      for (final (style, radius) in [
        (HorizontStyle.soft, HzSoft.card),
        (HorizontStyle.standard, HzRadius.r6),
      ]) {
        await tester.pumpWidget(
          _app(
            const HorizontNotice(
              HorizontStatus.warning,
              child: Text('Hinweis'),
            ),
            style: style,
          ),
        );
        // The theme animates from one style to the other.
        await tester.pumpAndSettle();
        final ink = tester.widget<Ink>(find.byType(Ink));
        expect(
          (ink.decoration! as BoxDecoration).borderRadius,
          BorderRadius.all(Radius.circular(radius)),
          reason: style.name,
        );
      }
    },
  );

  testWidgets('a chosen card carries the tick and says it is chosen', (
    tester,
  ) async {
    final handle = tester.ensureSemantics();
    await tester.pumpWidget(
      _app(
        HorizontSelectableCard(
          selected: true,
          onTap: () {},
          child: const Text('Pro'),
        ),
      ),
    );
    expect(find.byIcon(HorizontSymbols.check), findsOneWidget);
    expect(
      tester.getSemantics(find.byType(HorizontSelectableCard)),
      isSemantics(isSelected: true),
    );
    handle.dispose();
  });

  testWidgets('a chosen card has the 2 px frame only in the standard style', (
    tester,
  ) async {
    for (final style in HorizontStyle.values) {
      await tester.pumpWidget(
        _app(
          HorizontSelectableCard(
            selected: true,
            onTap: () {},
            child: const Text('Pro'),
          ),
          style: style,
        ),
      );
      await tester.pumpAndSettle();
      final frame = tester
          .widgetList<Container>(
            find.descendant(
              of: find.byType(HorizontSelectableCard),
              matching: find.byType(Container),
            ),
          )
          .first
          .foregroundDecoration;
      expect(
        frame != null,
        style == HorizontStyle.standard,
        reason: style.name,
      );
    }
  });

  testWidgets('a labelled selectable keeps its tap for screen readers', (
    tester,
  ) async {
    final handle = tester.ensureSemantics();
    await tester.pumpWidget(
      _app(
        HorizontSelectable(
          selected: false,
          onTap: () {},
          semanticsLabel: 'Linie 1',
          child: const Text('1'),
        ),
      ),
    );
    expect(
      tester.getSemantics(find.byType(HorizontSelectable)),
      isSemantics(label: 'Linie 1', hasTapAction: true),
    );
    handle.dispose();
  });

  testWidgets('icon buttons are ink, the accent only when chosen', (
    tester,
  ) async {
    await tester.pumpWidget(
      _app(
        Row(
          children: [
            IconButton(
              onPressed: () {},
              icon: const Icon(HorizontSymbols.search),
            ),
            IconButton(
              onPressed: () {},
              isSelected: true,
              icon: const Icon(HorizontSymbols.pushPinFill),
            ),
          ],
        ),
      ),
    );
    final colors = HorizontTheme.of(tester.element(find.byType(Row))).colors;
    Color? color(IconData d) =>
        IconTheme.of(tester.element(find.byIcon(d))).color;
    expect(color(HorizontSymbols.search), colors.text);
    expect(color(HorizontSymbols.pushPinFill), colors.accentText);
  });

  test('Kalkar Kompakt is a product with the accent Backstein', () {
    expect(HorizontProduct.kalkarKompakt.accentName, 'Backstein');
  });

  test('Gemarkung is a product with the accent Heide', () {
    expect(HorizontProduct.gemarkung.accentName, 'Heide');
    expect(HorizontProduct.gemarkung.light.accent, const Color(0xFF6A4A8E));
  });

  test('Streuwerk is a product with the accent Pflaume', () {
    expect(HorizontProduct.streuwerk.accentName, 'Pflaume');
    expect(HorizontProduct.streuwerk.light.accent, const Color(0xFF8A2E61));
  });

  test('Landbote is a product with the accent Altrhein', () {
    expect(HorizontProduct.landbote.accentName, 'Altrhein');
    expect(HorizontProduct.landbote.light.accent, const Color(0xFF1E6B66));
  });
}
