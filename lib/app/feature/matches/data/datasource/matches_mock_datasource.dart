import 'package:kickoff/core/storage/fixture_reader.dart';

class MatchMockDataSource {
  Future<Map<String, dynamic>> getMatchesByDate(String date) async => await FixtureReader.getJson('list_by_date.json');
  Future<Map<String, dynamic>> getLiveMatches() async => await FixtureReader.getJson('list_live.json');
}