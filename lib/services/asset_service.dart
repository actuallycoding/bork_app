import 'dart:convert';

import 'package:flutter/services.dart';

class AssetService {
  const AssetService();

  Future<dynamic> loadJson(String assetPath) async {
    final content = await rootBundle.loadString(assetPath);
    return jsonDecode(content);
  }

  Future<List<T>> loadJsonList<T>(
    String assetPath,
    T Function(Map<String, dynamic>) fromJson,
  ) async {
    final decoded = await loadJson(assetPath);

    if (decoded is! List) {
      throw FormatException(
        'Expected a JSON array in $assetPath.',
      );
    }

    return decoded.map<T>((item) {
      if (item is! Map<String, dynamic>) {
        throw FormatException(
          'Invalid JSON object in $assetPath.',
        );
      }

      return fromJson(item);
    }).toList(growable: false);
  }
}
