import 'package:kickoff/core/storage/fixture_reader.dart';

class LeagueDetailMockDataSource {
  Future<Map<String, dynamic>> getLeagueTable(String compId) async => await FixtureReader.getJson('get_league_table.json');
}