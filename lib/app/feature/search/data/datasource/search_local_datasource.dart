import 'package:kickoff/core/storage/hive_client.dart';

abstract class SearchLocalDataSource {
  Future<List<String>> getRecentSearches();
  Future<void> saveRecentSearch(String query);
  Future<void> clearRecentSearches();
  Future<Map<String, dynamic>?> getCachedSearchResults(String query);
  Future<void> cacheSearchResults(String query, Map<String, dynamic> rawJson);
}

class SearchLocalDataSourceImpl implements SearchLocalDataSource {
  static const String _boxName = 'recent_searches_box';
  static const String _cacheBoxName = 'search_cache_box';
  static const String _key = 'recent_queries';
  static const Duration _cacheDuration = Duration(hours: 1); // Arama sonuçları = 1 saat

  @override
  Future<Map<String, dynamic>?> getCachedSearchResults(String query) async {
    final cleanQuery = query.trim().toLowerCase();
    if (cleanQuery.isEmpty) return null;

    final box = await HiveClient.getBox(_cacheBoxName);
    final cachedRecord = box.get(cleanQuery);

    if (cachedRecord == null || cachedRecord is! Map) return null;

    final cachedAtMillis = cachedRecord['cached_at'] as int?;
    if (cachedAtMillis == null) return null;

    final cachedAt = DateTime.fromMillisecondsSinceEpoch(cachedAtMillis);
    if (DateTime.now().difference(cachedAt) > _cacheDuration) {
      await box.delete(cleanQuery);
      return null;
    }

    final rawData = cachedRecord['data'];
    if (rawData is Map && rawData.isNotEmpty) {
      return Map<String, dynamic>.from(rawData);
    }

    await box.delete(cleanQuery);
    return null;
  }

  @override
  Future<void> cacheSearchResults(String query, Map<String, dynamic> rawJson) async {
    final cleanQuery = query.trim().toLowerCase();
    if (cleanQuery.isEmpty || rawJson.isEmpty) return;

    final box = await HiveClient.getBox(_cacheBoxName);
    await box.put(cleanQuery, {
      'cached_at': DateTime.now().millisecondsSinceEpoch,
      'data': rawJson,
    });
  }

  @override
  Future<List<String>> getRecentSearches() async {
    final box = await HiveClient.getBox(_boxName);
    final List<dynamic>? list = box.get(_key);
    if (list == null) return [];
    return list.map((e) => e.toString()).toList();
  }

  @override
  Future<void> saveRecentSearch(String query) async {
    final clean = query.trim();
    if (clean.isEmpty) return;

    final box = await HiveClient.getBox(_boxName);
    final current = await getRecentSearches();

    current.removeWhere((item) => item.toLowerCase() == clean.toLowerCase());
    current.insert(0, clean);

    if (current.length > 10) {
      current.removeRange(10, current.length);
    }

    await box.put(_key, current);
  }

  @override
  Future<void> clearRecentSearches() async {
    final box = await HiveClient.getBox(_boxName);
    await box.delete(_key);
  }
}
