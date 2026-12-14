import 'package:kickoff/core/storage/hive_client.dart';

abstract class SearchLocalDataSource {
  Future<List<String>> getRecentSearches();
  Future<void> saveRecentSearch(String query);
  Future<void> clearRecentSearches();
}

class SearchLocalDataSourceImpl implements SearchLocalDataSource {
  static const String _boxName = 'recent_searches_box';
  static const String _key = 'recent_queries';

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