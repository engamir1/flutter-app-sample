// Widget tests for the catalogue app: the list renders, the search filter
// works and tapping a row opens the detail screen.

import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_app_sample/main.dart';

void main() {
  testWidgets('list screen shows the products', (tester) async {
    await tester.pumpWidget(const CatalogueApp());
    await tester.pumpAndSettle();

    expect(find.text('Catalogue'), findsOneWidget);
    expect(find.text('Aero Laptop Stand'), findsOneWidget);
    expect(find.text('Nimbus Wireless Keyboard'), findsOneWidget);
  });

  testWidgets('search narrows the list', (tester) async {
    await tester.pumpWidget(const CatalogueApp());
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField), 'keyboard');
    await tester.pumpAndSettle();

    expect(find.text('Nimbus Wireless Keyboard'), findsOneWidget);
    expect(find.text('Aero Laptop Stand'), findsNothing);
  });

  testWidgets('tapping a product opens the detail screen', (tester) async {
    await tester.pumpWidget(const CatalogueApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Aero Laptop Stand'));
    await tester.pumpAndSettle();

    expect(find.text('Add to cart'), findsOneWidget);
    expect(find.text('Desk'), findsOneWidget); // the category in the app bar
    expect(find.textContaining('Aluminium stand'), findsWidgets);
  });
}
