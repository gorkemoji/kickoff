import 'package:flutter/foundation.dart';
import 'package:kickoff/core/storage/fixture_reader.dart';

class LeagueDetailMockDataSource {
  Future<Map<String, dynamic>> getLeagueTable(String compId) async {
    try {
      return await FixtureReader.getJson('get_league_table.json');
    } catch (e) {
      debugPrint('Error in getLeagueTable mock: $e');
      return <String, dynamic>{};
    }
  }
}