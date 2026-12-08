import 'package:kickoff/core/network/dio_client.dart';

class LeagueDetailRemoteDataSource {
  final DioClient _client;
  LeagueDetailRemoteDataSource(this._client);

  Future<Map<String, dynamic>> getLeagueTable({required String compId, String? ccd, String? scd}) async {
    final Map<String, dynamic> queryParams = {
      'Category': 'soccer',
      if (ccd != null && ccd.isNotEmpty) 'Ccd': ccd,
      if (scd != null && scd.isNotEmpty) 'Scd': scd,
      'CompId': compId,
    };

    final response = await _client.dio.get(
      '/leagues/v2/get-table',
      queryParameters: queryParams,
    );
    return response.data as Map<String, dynamic>;
  }
}