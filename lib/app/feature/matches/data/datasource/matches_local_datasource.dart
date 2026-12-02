import 'dart:core';
import 'package:hive_ce/hive.dart';
import 'package:kickoff/core/extension/date_extension.dart';

abstract class MatchesLocalDataSource {
  Future<Map<String, dynamic>?> getCachedMatches(String date);
  Future<void> cacheMatches(String date, Map<String, dynamic> rawJson);
}

class MatchLocalDataSourceImpl implements MatchesLocalDataSource {
  static const String _boxName = 'matches_cache_box';

  Future<Box<dynamic>> _getBox() async {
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

    // TTL, eğer bugünse 5 dakika, geçmiş veya gelecek günse 12 saat
    final isToday = date == DateTime.now().toApiDateString();
    final ttl = isToday ? const Duration(minutes: 5) : const Duration(hours: 12);

    if (now.difference(cachedAt) > ttl) {
      await box.delete(date);
      return null;
    }

    final rawData = cachedRecord['data'];
    if (rawData is Map) return Map<String, dynamic>.from(rawData);

    return null;
  }

  @override
  Future<void> cacheMatches(String date, Map<String, dynamic> rawJson) async {
    final box = await _getBox();
    await box.put(date, {'cached_at': DateTime.now().millisecondsSinceEpoch, 'data': rawJson});
  }
}