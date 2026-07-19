import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:mini_katalog/main.dart';

void main() {
  testWidgets('Mini Katalog ana sayfayı açar', (WidgetTester tester) async {
    await tester.pumpWidget(const MiniCatalogApp());

    expect(find.text('Mini Katalog'), findsOneWidget);
    expect(find.text('Kablosuz Kulaklık'), findsOneWidget);
  });

  testWidgets('Ürün sepete eklenir ve sepet sayfası açılır',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MiniCatalogApp());

    await tester.tap(find.text('Kablosuz Kulaklık'));
    await tester.pumpAndSettle();
    final addButton = find.text('Sepete Ekle');
    await tester.ensureVisible(addButton);
    await tester.tap(addButton);
    await tester.pump();

    expect(find.text('Kablosuz Kulaklık sepete eklendi.'), findsOneWidget);
    expect(find.text('Sepeti Gör'), findsNWidgets(2));

    final viewCartButton = find.widgetWithText(FilledButton, 'Sepeti Gör');
    await tester.ensureVisible(viewCartButton);
    await tester.tap(viewCartButton);
    await tester.pumpAndSettle();

    expect(find.text('Sepetim'), findsOneWidget);
    expect(find.text('Kablosuz Kulaklık'), findsOneWidget);
    expect(find.text('899.90 ₺'), findsNWidgets(2));
  });
}
