import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mad_act3/main.dart';

void main() {
  testWidgets('renders the dish grid', (WidgetTester tester) async {
    await tester.pumpWidget(const KapampanganDishesApp());

    expect(find.text('Kapampangan Dishes'), findsOneWidget);
    expect(find.text('Tocino'), findsOneWidget);
    expect(find.byType(GridView), findsOneWidget);
  });

  testWidgets('card action opens the item details', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const KapampanganDishesApp());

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
  });
}
