import 'package:material_ui/material_ui.dart';

class ColorParserUtil {
  /// Hex renk dizesini (#FFFFFF veya FFFFFF) Flutter Color nesnesine dönüştürür
  static Color? parseHexColor(String? hexString) {
    if (hexString == null || hexString.trim().isEmpty) return null;
    final cleanHex = hexString.replaceAll('#', '').trim();
    if (cleanHex.length == 6) {
      return Color(int.parse('FF$cleanHex', radix: 16));
    }
    return null;
  }
}