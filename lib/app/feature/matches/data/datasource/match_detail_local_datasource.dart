import 'package:flutter/foundation.dart';
import 'package:kickoff/core/storage/hive_client.dart';

class MatchDetailLocalDataSource {
  static const String _boxName = 'match_details_cache_box';

  Future<dynamic> getCachedDetail({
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
    return rawData;
  }

  Future<void> cacheDetail({
    required String type,
    required String matchId,
    required dynamic rawData,
  }) async {
    if (rawData == null) return;
    final key = '${type}_$matchId';
    final box = await HiveClient.getBox(_boxName);
    await box.put(key, {
      'cached_at': DateTime.now().millisecondsSinceEpoch,
      'data': rawData,
    });
    debugPrint('Cached $type in Hive for matchId: $matchId');
  }
}
