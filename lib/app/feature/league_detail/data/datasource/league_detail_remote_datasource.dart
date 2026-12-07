import 'package:kickoff/core/network/dio_client.dart';

class LeagueDetailRemoteDataSource {
  final DioClient _client;
  LeagueDetailRemoteDataSource(this._client);

  Future<Map<String, dynamic>> getLeagueTable(String compId) async {
    final response = await _client.dio.get('/leagues/v2/get-table',
      queryParameters: {
        'Category': 'soccer',
        'CompId': compId,
      },
    );
    return response.data as Map<String, dynamic>;
  }
}