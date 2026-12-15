import 'package:flutter/foundation.dart';
import 'package:hive_ce/hive.dart';

class HiveClient {
  static Future<Box<dynamic>> getBox(String boxName) async {
    if (Hive.isBoxOpen(boxName)) return Hive.box<dynamic>(boxName);
    return await Hive.openBox<dynamic>(boxName);
  }

  /// Çıkış yapıldığında tüm Hive önbelleğini temizler
  static Future<void> clearAllBoxes() async {
    try {
      final boxNames = [
        'matches_cache_box',
        'match_details_cache_box',
        'team_detail_cache_box',
        'league_detail_cache_box',
        'recent_searches_box',
        'search_cache_box',
        'popular_leagues_box',
      ];

      for (final name in boxNames) {
        if (Hive.isBoxOpen(name)) {
          final box = Hive.box<dynamic>(name);
          await box.clear();
        } else {
          final box = await Hive.openBox<dynamic>(name);
          await box.clear();
        }
      }
      debugPrint('All Hive cache boxes cleared successfully on sign out.');
    } catch (e) {
      debugPrint('Hive clearAllBoxes error: $e');
    }
  }
}
