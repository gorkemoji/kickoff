import 'package:kickoff/core/storage/hive_client.dart';

class MatchDetailLocalDataSource {
  static const String _boxName = 'match_details_cache_box';

  Future<Map<String, dynamic>?> getCachedDetail({
    required String type,
    required String matchId,
    required bool isLive,
  }) async {
    final key = '${type}_$matchId';
    final box = await HiveClient.getBox(_boxName);
    final cachedRecord = box.get(key);

    if (cachedRecord == null || cachedRecord is! Map) return null;

    final cachedAtMillis = cachedRecord['cached_at'] as int?;
    if (cachedAtMillis == null) return null;

    final cachedAt = DateTime.fromMillisecondsSinceEpoch(cachedAtMillis);
    final ttl = isLive ? const Duration(seconds: 60) : const Duration(days: 7);

    if (DateTime.now().difference(cachedAt) > ttl) {
      await box.delete(key);
      return null;
    }

    final rawData = cachedRecord['data'];
    if (rawData is Map && rawData.isNotEmpty) {
      return Map<String, dynamic>.from(rawData);
    }

    await box.delete(key);
    return null;
  }

  Future<void> cacheDetail({
    required String type,
    required String matchId,
    required Map<String, dynamic> rawJson,
  }) async {
    if (rawJson.isEmpty) return;
    final key = '${type}_$matchId';
    final box = await HiveClient.getBox(_boxName);
    await box.put(key, {
      'cached_at': DateTime.now().millisecondsSinceEpoch,
      'data': rawJson,
    });
  }
}
