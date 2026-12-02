import 'package:kickoff/app/feature/matches/data/model/match_group_model.dart';
import 'package:kickoff/core/storage/fixture_reader.dart';

class MatchMockDataSource {
  Future<List<MatchGroupModel>> getMatchesByDate(String date) async {
    final json = await FixtureReader.getJson('list_by_date.json');
    final stages = json['Stages'] as List<dynamic>? ?? [];
    return stages
        .map((s) => MatchGroupModel.fromJson(s as Map<String, dynamic>))
        .toList();
  }

  Future<List<MatchGroupModel>> getLiveMatches() async {
    final json = await FixtureReader.getJson('list_live.json');
    final stages = json['Stages'] as List<dynamic>? ?? [];
    return stages
        .map((s) => MatchGroupModel.fromJson(s as Map<String, dynamic>))
        .toList();
  }
}