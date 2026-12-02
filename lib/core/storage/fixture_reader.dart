import 'dart:convert';
import 'package:flutter/services.dart';

class FixtureReader {
  static Future<Map<String, dynamic>> getJson(String fileName) async {
    final rawString = await rootBundle.loadString('assets/fixtures/$fileName');
    final decoded = json.decode(rawString);

    if (decoded is Map<String, dynamic>) return decoded;
    if (decoded is Map) return Map<String, dynamic>.from(decoded);
    return <String, dynamic>{};
  }
}