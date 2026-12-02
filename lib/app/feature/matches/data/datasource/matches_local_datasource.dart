import 'dart:core';
import 'package:hive_ce/hive.dart';
import 'package:kickoff/app/feature/matches/data/helper/matches_cache_helper.dart';

abstract class MatchesLocalDataSource {
  Future<Map<String, dynamic>?> getCachedMatches(String date);
  Future<void> cacheMatches(String date, Map<String, dynamic> rawJson);
}

class MatchLocalDataSourceImpl implements MatchesLocalDataSource {
  static const String _boxName = 'matches_cache_box';

  Future<Box<dynamic>> _getBox() async { // hive boxını açar
    if (Hive.isBoxOpen(_boxName)) return Hive.box<dynamic>(_boxName);
    return await Hive.openBox<dynamic>(_boxName);
  }

  @override
  Future<Map<String, dynamic>?> getCachedMatches(String date) async {
    final box = await _getBox();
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
    final box = await _getBox();
    await box.put(date, {'cached_at': DateTime.now().millisecondsSinceEpoch, 'data': rawJson});
  }
}