import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:justic_app/app/binding_effect_docket_app.dart';

void main() {
  testWidgets('app boots and renders the súmulas home', (tester) async {
    await tester.pumpWidget(const BindingEffectDocketApp());
    // Dockets load asynchronously from the asset bundle; let the
    // FutureBuilder resolve and the list settle.
    await tester.pumpAndSettle();

    // App bar menu button renders.
    expect(find.byIcon(Icons.menu), findsOneWidget);
    // The data-driven header renders once dockets are loaded.
    expect(find.text('Súmulas Vinculantes!'), findsOneWidget);
  });
}
