import 'package:flutter/foundation.dart';
import 'package:kickoff/core/storage/fixture_reader.dart';

class MatchMockDataSource {
  Future<Map<String, dynamic>> getMatchesByDate(String date) async {
    try {
      return await FixtureReader.getJson('list_by_date.json');
    } catch (e) {
      debugPrint('Error in getMatchesByDate mock: $e');
      return <String, dynamic>{};
    }
  }

  Future<Map<String, dynamic>> getLiveMatches() async {
    try {
      return await FixtureReader.getJson('list_live.json');
    } catch (e) {
      debugPrint('Error in getLiveMatches mock: $e');
      return <String, dynamic>{};
    }
  }

  Future<Map<String, dynamic>> getIncidents(String matchId) async {
    try {
      return await FixtureReader.getJson('match_incidents.json');
    } catch (e) {
      debugPrint('Error in getIncidents mock: $e');
      return <String, dynamic>{};
    }
  }

  Future<Map<String, dynamic>> getLineups(String matchId) async {
    try {
      return await FixtureReader.getJson('match_lineups.json');
    } catch (e) {
      debugPrint('Error in getLineups mock: $e');
      return <String, dynamic>{};
    }
  }

  Future<Map<String, dynamic>> getStatistics(String matchId) async {
    try {
      return await FixtureReader.getJson('match_statistics.json');
    } catch (e) {
      debugPrint('Error in getStatistics mock: $e');
      return <String, dynamic>{};
    }
  }

  Future<Map<String, dynamic>> getPastMatches(String matchId) async {
    try {
      return await FixtureReader.getJson('past_matches.json');
    } catch (e) {
      debugPrint('Error in getPastMatches mock: $e');
      return <String, dynamic>{};
    }
  }
}