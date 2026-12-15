import 'package:flutter/foundation.dart';
import 'package:kickoff/app/feature/matches/data/model/match_group_model.dart';
import 'package:kickoff/app/feature/matches/domain/entity/match_group.dart';
import 'package:kickoff/core/storage/fixture_reader.dart';

class LeaguesMockDataSource {
  Future<Map<String, dynamic>> getPopularLeaguesRaw() async {
    try {
      return await FixtureReader.getJson('list_popular.json');
    } catch (e) {
      debugPrint('Error in getPopularLeaguesRaw mock: $e');
      return <String, dynamic>{};
    }
  }

  Future<List<MatchGroup>> getPopularLeagues() async {
    try {
      final rawJson = await getPopularLeaguesRaw();
      return parsePopularLeaguesJson(rawJson);
    } catch (e) {
      debugPrint('Error in getPopularLeagues mock: $e');
      return [];
    }
  }

  List<MatchGroup> parsePopularLeaguesJson(Map<String, dynamic> json) {
    try {
      final rawStages = json['Stages'] as List<dynamic>? ?? [];
      return rawStages.map((s) {
        final map = s is Map<String, dynamic> ? s : Map<String, dynamic>.from(s as Map);
        return MatchGroupModel.fromJson(map).toEntity();
      }).toList();
    } catch (e) {
      debugPrint('Error in parsePopularLeaguesJson: $e');
      return [];
    }
  }
}