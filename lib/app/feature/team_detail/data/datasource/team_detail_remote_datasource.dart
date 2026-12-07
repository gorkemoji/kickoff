import 'package:kickoff/core/network/dio_client.dart';

class TeamDetailRemoteDataSource {
  final DioClient _client;
  TeamDetailRemoteDataSource(this._client);

  Future<Map<String, dynamic>> getTeamDetail(String teamId) async {
    final response = await _client.dio.get('/teams/detail', queryParameters: {'ID': teamId},
    );
    return response.data as Map<String, dynamic>;
  }
}