import 'package:flutter_test/flutter_test.dart';
import 'package:justic_app/models/docket_model.dart';

void main() {
  group('Docket.fromJson', () {
    test('parses a valid docket', () {
      final docket = Docket.fromJson({
        'sv': 1,
        'court': 'STF',
        'description': 'Example description',
        'tags': ['tag one', 'tag two'],
      });

      expect(docket.sv, 1);
      expect(docket.court, 'STF');
      expect(docket.description, 'Example description');
      expect(docket.tags, ['tag one', 'tag two']);
    });

    test('uses safe defaults for missing optional values', () {
      final docket = Docket.fromJson({});

      expect(docket.sv, -1);
      expect(docket.court, 'STF');
      expect(docket.description, '');
      expect(docket.tags, isEmpty);
    });
  });
}
