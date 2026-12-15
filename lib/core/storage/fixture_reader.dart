import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

class FixtureReader {
  static Future<Map<String, dynamic>> getJson(String fileName) async {
    try {
      final rawString = await rootBundle.loadString('assets/fixtures/$fileName');
      final decoded = json.decode(rawString);

      if (decoded is Map<String, dynamic>) return decoded;
      if (decoded is Map) return Map<String, dynamic>.from(decoded);
      return <String, dynamic>{};
    } catch (e, stackTrace) {
      debugPrint('Error reading fixture asset ($fileName): $e\n$stackTrace');
      return <String, dynamic>{};
    }
  }
}