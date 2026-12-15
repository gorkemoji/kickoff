import 'package:kickoff/core/storage/hive_client.dart';

abstract class LeaguesLocalDataSource {
  Future<Map<String, dynamic>?> getCachedPopularLeagues();
  Future<void> cachePopularLeagues(Map<String, dynamic> rawJson);
}

class LeaguesLocalDataSourceImpl implements LeaguesLocalDataSource {
  static const String _boxName = 'leagues_cache_box';
  static const String _key = 'popular_leagues_key';
  static const Duration _ttl = Duration(hours: 1); // 1 Saatlik TTL

  @override
  Future<Map<String, dynamic>?> getCachedPopularLeagues() async {
    final box = await HiveClient.getBox(_boxName);
    final cachedRecord = box.get(_key);

    if (cachedRecord == null || cachedRecord is! Map) return null;

    final cachedAtMillis = cachedRecord['cached_at'] as int?;
    if (cachedAtMillis == null) return null;

    final cachedAt = DateTime.fromMillisecondsSinceEpoch(cachedAtMillis);
    if (DateTime.now().difference(cachedAt) > _ttl) {
      await box.delete(_key);
      return null;
    }

    final rawData = cachedRecord['data'];
    if (rawData is Map) return Map<String, dynamic>.from(rawData);
    return null;
  }

  @override
  Future<void> cachePopularLeagues(Map<String, dynamic> rawJson) async {
    final box = await HiveClient.getBox(_boxName);
    await box.put(_key, {
      'cached_at': DateTime.now().millisecondsSinceEpoch,
      'data': rawJson,
    });
  }
}