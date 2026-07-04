import 'dart:convert';

import 'package:flutter/services.dart' show rootBundle;
import 'package:justic_app/models/docket_model.dart';

class DocketRepository {
  const DocketRepository({this.assetPath = 'assets/sumulas.json'});

  final String assetPath;

  Future<List<Docket>> fetchDockets() async {
    final body = await rootBundle.loadString(assetPath);
    return parseDockets(body);
  }

  static List<Docket> parseDockets(String body) {
    final decoded = jsonDecode(body);
    if (decoded is! List) {
      throw const FormatException('Expected a JSON array of dockets.');
    }

    return decoded
        .whereType<Map<String, dynamic>>()
        .map(Docket.fromJson)
        .toList(growable: false);
  }
}
