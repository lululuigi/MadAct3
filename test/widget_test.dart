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
}
