import 'dart:convert';
import 'package:flutter/services.dart';

class FixtureReader {
  static Future<dynamic> getJson(String fileName) async {
    final rawString = await rootBundle.loadString('assets/fixtures/$fileName');
    return json.decode(rawString);
  }
}