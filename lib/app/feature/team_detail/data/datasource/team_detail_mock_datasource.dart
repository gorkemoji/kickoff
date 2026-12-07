import 'package:kickoff/core/storage/fixture_reader.dart';

class TeamDetailMockDataSource {
  Future<Map<String, dynamic>> getTeamDetail(String teamId) async => await FixtureReader.getJson('team_detail.json');
}