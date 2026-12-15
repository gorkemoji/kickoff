import 'package:flutter/foundation.dart';
import 'package:kickoff/core/storage/fixture_reader.dart';

class TeamDetailMockDataSource {
  Future<Map<String, dynamic>> getTeamDetail(String teamId) async {
    try {
      return await FixtureReader.getJson('team_detail.json');
    } catch (e) {
      debugPrint('Error in getTeamDetail mock: $e');
      return <String, dynamic>{};
    }
  }
}