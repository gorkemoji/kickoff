import 'package:kickoff/core/storage/hive_client.dart';

class TeamDetailLocalDataSource {
  static const String _boxName = 'team_detail_cache_box';
  static const Duration _cacheDuration = Duration(hours: 12);

  Future<Map<String, dynamic>?> getCachedTeamDetail(String teamId) async {
    final box = await HiveClient.getBox(_boxName);
    final cachedRecord = box.get(teamId);

    if (cachedRecord == null || cachedRecord is! Map) return null;

    final cachedAtMillis = cachedRecord['cached_at'] as int?;
    if (cachedAtMillis == null) return null;

    final cachedAt = DateTime.fromMillisecondsSinceEpoch(cachedAtMillis);
    if (DateTime.now().difference(cachedAt) > _cacheDuration) {
      await box.delete(teamId);
      return null;
    }

    final rawData = cachedRecord['data'];
    if (rawData is Map && rawData.isNotEmpty && rawData.containsKey('Stages') &&
        rawData['Stages'] is List && (rawData['Stages'] as List).isNotEmpty) {
      return Map<String, dynamic>.from(rawData);
    }

    await box.delete(teamId);
    return null;
  }

  Future<void> cacheTeamDetail(String teamId, Map<String, dynamic> json) async {
    if (json.isEmpty || !json.containsKey('Stages') || json['Stages'] is! List || (json['Stages'] as List).isEmpty) return;

    final box = await HiveClient.getBox(_boxName);
    await box.put(teamId, {
      'cached_at': DateTime.now().millisecondsSinceEpoch,
      'data': json,
    });
  }
}