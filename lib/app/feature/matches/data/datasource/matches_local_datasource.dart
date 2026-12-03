import 'dart:core';
import 'package:kickoff/app/feature/matches/data/helper/matches_cache_helper.dart';
import 'package:kickoff/core/storage/hive_client.dart';

abstract class MatchesLocalDataSource {
  Future<Map<String, dynamic>?> getCachedMatches(String date);
  Future<void> cacheMatches(String date, Map<String, dynamic> rawJson);
}

class MatchLocalDataSourceImpl implements MatchesLocalDataSource {
  static const String _boxName = 'matches_cache_box';

  @override
  Future<Map<String, dynamic>?> getCachedMatches(String date) async {
    final box = await HiveClient.getBox(_boxName);
    final cachedRecord = box.get(date);

    if (cachedRecord == null || cachedRecord is! Map) return null;

    final cachedAtMillis = cachedRecord['cached_at'] as int?;
    if (cachedAtMillis == null) return null;

    final cachedAt = DateTime.fromMillisecondsSinceEpoch(cachedAtMillis);
    final now = DateTime.now();
    final rawData = cachedRecord['data'];

    final ttl = MatchesCacheHelper.calculateTtl(date, rawData);

    if (now.difference(cachedAt) > ttl) { // süre dolmuşsa bayat veri silinir
      await box.delete(date);
      return null;
    }

    if (rawData is Map) return Map<String, dynamic>.from(rawData);
    return null;
  }

  @override
  Future<void> cacheMatches(String date, Map<String, dynamic> rawJson) async {
    final box = await HiveClient.getBox(_boxName);
    await box.put(date, {'cached_at': DateTime.now().millisecondsSinceEpoch, 'data': rawJson});
  }
}