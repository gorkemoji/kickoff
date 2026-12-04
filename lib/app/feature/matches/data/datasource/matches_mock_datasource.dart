import 'package:kickoff/core/storage/fixture_reader.dart';

class MatchMockDataSource {
  Future<Map<String, dynamic>> getMatchesByDate(String date) async => await FixtureReader.getJson('list_by_date.json');
  Future<Map<String, dynamic>> getLiveMatches() async => await FixtureReader.getJson('list_live.json');
  Future<Map<String, dynamic>> getIncidents(String matchId) async => await FixtureReader.getJson('match_incidents.json');
  Future<Map<String, dynamic>> getLineups(String matchId) async => await FixtureReader.getJson('match_lineups.json');
  Future<Map<String, dynamic>> getStatistics(String matchId) async => await FixtureReader.getJson('match_statistics.json');
  Future<Map<String, dynamic>> getPastMatches(String matchId) async => await FixtureReader.getJson('past_matches.json');
}