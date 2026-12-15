import 'package:kickoff/app/feature/matches/data/model/match_group_model.dart';
import 'package:kickoff/app/feature/matches/domain/entity/match_group.dart';
import 'package:kickoff/core/network/dio_client.dart';

class LeaguesRemoteDataSource {
  final DioClient _client;

  LeaguesRemoteDataSource(this._client);

  Future<Map<String, dynamic>> getPopularLeaguesRaw() async {
    final response = await _client.dio.get(
      '/leagues/v2/list-popular',
      queryParameters: {'timezone': '3'},
    );
    return response.data as Map<String, dynamic>? ?? {};
  }

  Future<List<MatchGroup>> getPopularLeagues() async {
    final rawJson = await getPopularLeaguesRaw();
    final rawStages = rawJson['Stages'] as List<dynamic>? ?? [];

    return rawStages.map((s) {
      final map = s is Map<String, dynamic> ? s : Map<String, dynamic>.from(s as Map);
      return MatchGroupModel.fromJson(map).toEntity();
    }).toList();
  }
}