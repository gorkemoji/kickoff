import 'package:kickoff/core/storage/hive_client.dart';

class LeagueDetailLocalDataSource {
  static const String _boxName = 'league_detail_cache_box';
  static const Duration _cacheDuration = Duration(hours: 1); // Puan durumu = 1 saat

  Future<Map<String, dynamic>?> getCachedLeagueTable(String compId) async {
    final box = await HiveClient.getBox(_boxName);
    final cachedRecord = box.get(compId);

    if (cachedRecord == null || cachedRecord is! Map) return null;

    final cachedAtMillis = cachedRecord['cached_at'] as int?;
    if (cachedAtMillis == null) return null;

    final cachedAt = DateTime.fromMillisecondsSinceEpoch(cachedAtMillis);
    if (DateTime.now().difference(cachedAt) > _cacheDuration) {
      await box.delete(compId);
      return null;
    }

    final rawData = cachedRecord['data'];
    if (rawData is Map && rawData.isNotEmpty) {
      return Map<String, dynamic>.from(rawData);
    }

    await box.delete(compId);
    return null;
  }

  Future<void> cacheLeagueTable(String compId, Map<String, dynamic> json) async {
    if (json.isEmpty) return;

    final box = await HiveClient.getBox(_boxName);
    await box.put(compId, {
      'cached_at': DateTime.now().millisecondsSinceEpoch,
      'data': json,
    });
  }
}