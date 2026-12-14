import 'package:kickoff/app/feature/matches/data/model/match_group_model.dart';
import 'package:kickoff/app/feature/matches/data/model/match_team_model.dart';
import 'package:kickoff/app/feature/search/domain/entity/player_item.dart';
import 'package:kickoff/app/feature/search/domain/entity/search_result.dart';
import 'package:kickoff/core/storage/fixture_reader.dart';

class SearchMockDataSource {
  Future<SearchResult> searchByName(String query) async {
    try {
      final json = await FixtureReader.getJson('search_by_name.json');
      final rawTeams = json['Teams'] as List<dynamic>? ?? [];
      final rawStages = json['Stages'] as List<dynamic>? ?? [];
      final rawPlayers = json['Players'] as List<dynamic>? ?? [];

      final teams = rawTeams.map((t) => MatchTeamModel.fromJson(t).toEntity()).toList();
      final leagues = rawStages.map((s) => MatchGroupModel.fromJson(s as Map<String, dynamic>).toEntity()).toList();
      final players = rawPlayers.map((p) {
        final map = p is Map<String, dynamic> ? p : Map<String, dynamic>.from(p as Map);
        return PlayerItem(
          id: map['ID']?.toString() ?? map['Pid']?.toString() ?? '',
          name: map['Pnm']?.toString() ?? map['Nm']?.toString() ?? 'Player',
          teamName: map['Tnm']?.toString(),
          country: map['CoNm']?.toString(),
          imageUrl: map['ImageUrl']?.toString(),
          logoPath: map['Img']?.toString(),
          firstColor: map['firstColor']?.toString(),
        );
      }).toList();

      final cleanQuery = query.toLowerCase().trim();
      if (cleanQuery.isEmpty) return const SearchResult();

      final filteredTeams = teams.where((t) => t.name.toLowerCase().contains(cleanQuery)).toList();
      final filteredLeagues = leagues.where((l) => l.leagueName.toLowerCase().contains(cleanQuery)).toList();
      final filteredPlayers = players.where((p) => p.name.toLowerCase().contains(cleanQuery)).toList();

      return SearchResult(
        teams: filteredTeams.isNotEmpty ? filteredTeams : teams.take(3).toList(),
        leagues: filteredLeagues.isNotEmpty ? filteredLeagues : leagues.take(3).toList(),
        players: filteredPlayers,
      );
    } catch (_) {
      return const SearchResult();
    }
  }
}