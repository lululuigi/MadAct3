import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mad_act3/data/sample_items.dart';
import 'package:mad_act3/main.dart';
import 'package:mad_act3/models/item.dart';

/// Logical screen sizes used by the layout tests.
const List<(String, Size)> _screenCases = <(String, Size)>[
  ('small phone', Size(320, 568)),
  ('small phone landscape', Size(568, 320)),
  ('large phone', Size(430, 932)),
  ('large phone landscape', Size(932, 430)),
  ('tablet portrait', Size(800, 1280)),
  ('tablet landscape', Size(1280, 800)),
];

void main() {
  group('sample data', () {
    test('contains exactly the seven required dishes', () {
      expect(sampleItems.map((Item item) => item.title).toList(), <String>[
        'Tocino',
        'Sisig',
        'Bringhe',
        'Pindang Damulag',
        'Buro',
        'Camaru',
        'Morcon',
      ]);

      for (final Item item in sampleItems) {
        expect(item.description.trim(), isNotEmpty);
        expect(item.actionLabel.trim(), isNotEmpty);
      }

      // Distinct icons make the cards easier to scan at a glance.
      expect(sampleItems.map((Item item) => item.icon).toSet(), hasLength(7));
    });
  });

  group('responsive grid', () {
    for (final (String name, Size size) in _screenCases) {
      for (final double textScale in <double>[1.0, 2.0]) {
        testWidgets('renders without overflow on $name at ${textScale}x text', (
          WidgetTester tester,
        ) async {
          await _pumpApp(tester, size, textScale: textScale);

          expect(find.byType(GridView), findsOneWidget);
          expect(tester.takeException(), isNull);

          // Walk every card so lazily built grid children are laid out and
          // checked too, not just the first screenful.
          await _visitEveryCard(tester);
        });
      }
    }

    testWidgets('uses a max-extent grid delegate', (WidgetTester tester) async {
      await _pumpApp(tester, const Size(430, 932));

      final GridView grid = tester.widget<GridView>(find.byType(GridView));
      expect(
        grid.gridDelegate,
        isA<SliverGridDelegateWithMaxCrossAxisExtent>(),
      );
    });
  });

  group('card interactions', () {
    testWidgets('card action opens the item details', (
      WidgetTester tester,
    ) async {
      await _pumpApp(tester, const Size(430, 932));

      await tester.tap(find.widgetWithText(FilledButton, 'View details').first);
      await tester.pumpAndSettle();

      expect(find.byType(AlertDialog), findsOneWidget);
      expect(
        find.descendant(
          of: find.byType(AlertDialog),
          matching: find.text('Tocino'),
        ),
        findsOneWidget,
      );
      expect(tester.takeException(), isNull);
    });

    testWidgets('details dialog does not overflow at 2.0 text scale', (
      WidgetTester tester,
    ) async {
      await _pumpApp(tester, const Size(320, 568), textScale: 2.0);

      await tester.tap(find.widgetWithText(FilledButton, 'View details').first);
      await tester.pumpAndSettle();

      expect(find.byType(AlertDialog), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  });

  group('accessibility', () {
    testWidgets('icon-only button has a tooltip and opens the about dialog', (
      WidgetTester tester,
    ) async {
      await _pumpApp(tester, const Size(430, 932));

      expect(find.byTooltip('About this app'), findsOneWidget);

      await tester.tap(find.byTooltip('About this app'));
      await tester.pumpAndSettle();

      expect(find.text('Kapampangan Dishes'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    testWidgets('cards expose readable semantics labels', (
      WidgetTester tester,
    ) async {
      final SemanticsHandle handle = tester.ensureSemantics();
      try {
        await _pumpApp(tester, const Size(430, 932));

        expect(
          find.bySemanticsLabel('Tocino. ${sampleItems.first.description}'),
          findsOneWidget,
        );
        expect(find.bySemanticsLabel('View details: Tocino'), findsOneWidget);
      } finally {
        handle.dispose();
      }
    });

    testWidgets('interactive controls meet the 48dp target size', (
      WidgetTester tester,
    ) async {
      await _pumpApp(tester, const Size(430, 932));

      final Size actionSize = tester.getSize(
        find.widgetWithText(FilledButton, 'View details').first,
      );
      final Size infoSize = tester.getSize(find.byTooltip('About this app'));

      expect(actionSize.height, greaterThanOrEqualTo(48));
      expect(infoSize.width, greaterThanOrEqualTo(48));
      expect(infoSize.height, greaterThanOrEqualTo(48));
    });
  });
}

/// Pumps the app at a logical screen size and text scale.
///
/// The test view uses a device pixel ratio of 1 so physical and logical sizes
/// are identical and the test names stay easy to read.
Future<void> _pumpApp(
  WidgetTester tester,
  Size size, {
  double textScale = 1.0,
}) async {
  tester.view.devicePixelRatio = 1.0;
  tester.view.physicalSize = size;
  tester.platformDispatcher.textScaleFactorTestValue = textScale;

  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
  addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);

  await tester.pumpWidget(const KapampanganDishesApp());
  await tester.pumpAndSettle();
}

/// Scrolls through the grid and checks for overflow after each newly reached
/// card.
Future<void> _visitEveryCard(WidgetTester tester) async {
  final Finder scrollable = find.descendant(
    of: find.byType(GridView),
    matching: find.byType(Scrollable),
  );

  for (final Item item in sampleItems) {
    await tester.scrollUntilVisible(
      find.text(item.title),
      300,
      scrollable: scrollable,
    );
    await tester.pumpAndSettle();
    expect(
      tester.takeException(),
      isNull,
      reason: 'Layout overflow while showing ${item.title}',
    );
  }
}
