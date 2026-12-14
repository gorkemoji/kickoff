import 'package:dio/dio.dart';
import 'package:kickoff/app/feature/matches/data/model/match_group_model.dart';
import 'package:kickoff/app/feature/matches/data/model/match_team_model.dart';
import 'package:kickoff/app/feature/search/domain/entity/player_item.dart';
import 'package:kickoff/app/feature/search/domain/entity/search_result.dart';
import 'package:kickoff/core/network/dio_client.dart';

class SearchRemoteDataSource {
  final DioClient _client;

  SearchRemoteDataSource(this._client);

  Future<SearchResult> searchByName(String query, {CancelToken? cancelToken}) async {
    final response = await _client.dio.get(
      '/v2/search',
      queryParameters: {
        'Query': query,
        'Category': 'soccer',
      },
      cancelToken: cancelToken,
    );

    final json = response.data as Map<String, dynamic>? ?? {};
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

    return SearchResult(teams: teams, leagues: leagues, players: players);
  }
}