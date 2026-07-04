import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:justic_app/models/docket_model.dart';
import 'package:justic_app/widgets/home_page_body.dart';

void main() {
  testWidgets('renders provided dockets', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: HomePageBody(
            dockets: [
              Docket(sv: 10, description: 'Ten description', tags: ['ten']),
              Docket(sv: 20, description: 'Twenty description', tags: ['twenty']),
            ],
          ),
        ),
      ),
    );

    expect(find.text('Súmula: 10'), findsOneWidget);
    expect(find.text('Súmula: 20'), findsOneWidget);
  });
}
