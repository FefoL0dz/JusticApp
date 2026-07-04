import 'package:flutter_test/flutter_test.dart';
import 'package:justic_app/repositories/docket_repository.dart';

void main() {
  group('DocketRepository.parseDockets', () {
    test('parses a JSON array of dockets', () {
      final dockets = DocketRepository.parseDockets('''
      [
        {"sv": 1, "description": "First", "tags": ["a"]},
        {"sv": 2, "description": "Second", "tags": ["b"]}
      ]
      ''');

      expect(dockets, hasLength(2));
      expect(dockets.first.sv, 1);
      expect(dockets.last.description, 'Second');
    });

    test('returns an empty list for an empty JSON array', () {
      final dockets = DocketRepository.parseDockets('[]');

      expect(dockets, isEmpty);
    });
  });
}
