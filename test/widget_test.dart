// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../lib/main.dart';

void main() {
  testWidgets('Cambia el tema a oscuro y claro', (WidgetTester tester) async {
    // Construye la app y muestra el HomePage
    await tester.pumpWidget(const MyApp());

    // Verifica que el texto inicial sea modo claro
    expect(find.text('Modo Claro Activado'), findsOneWidget);
    expect(find.text('Modo Oscuro Activado'), findsNothing);

    // Cambia el switch a modo oscuro
    await tester.tap(find.byType(Switch));
    await tester.pumpAndSettle();

    // Verifica que el texto cambió a modo oscuro
    expect(find.text('Modo Oscuro Activado'), findsOneWidget);
    expect(find.text('Modo Claro Activado'), findsNothing);
  });
}
