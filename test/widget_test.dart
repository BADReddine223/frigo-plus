import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:frigo_plus/main.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('Frigo+ accueil, frigo et ajout', (tester) async {
    SharedPreferences.setMockInitialValues({});
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();
    expect(find.text('Frigo+'), findsWidgets);
    expect(find.text('Recettes du jour'), findsOneWidget);
    expect(find.text('Omelette'), findsOneWidget);
    await tester.tap(find.text('Frigo'));
    await tester.pumpAndSettle();
    expect(find.text('Mon frigo'), findsWidgets);
    expect(find.text('Œufs'), findsOneWidget);
    await tester.tap(find.text('Recettes'));
    await tester.pumpAndSettle();
    expect(find.text('Salade'), findsOneWidget);
  });
}
