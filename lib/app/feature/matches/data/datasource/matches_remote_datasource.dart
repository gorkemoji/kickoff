import 'dart:core';
import 'package:kickoff/core/network/dio_client.dart';

class MatchRemoteDataSource {
  final DioClient _client;
  MatchRemoteDataSource(this._client);

  Future<Map<String, dynamic>> getMatchesByDate(String date) async {
    final response = await _client.dio.get(
      '/matches/v2/list-by-date',
      queryParameters: {
        'Category': 'soccer',
        'Date': date,
        'Timezone': '3',
      },
    );
    return response.data as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> getLiveMatches() async {
    final response = await _client.dio.get(
      '/matches/v2/list-live',
      queryParameters: {
        'Category': 'soccer',
        'Timezone': '3',
      },
    );
    return response.data as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> getIncidents(String matchId) async {
    final response = await _client.dio.get(
      '/matches/v2/get-incidents',
      queryParameters: {'Eid': matchId, 'Category': 'soccer'},
    );
    return response.data as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> getLineups(String matchId) async {
    final response = await _client.dio.get(
      '/matches/v2/get-lineups',
      queryParameters: {'Eid': matchId, 'Category': 'soccer'},
    );
    return response.data as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> getStatistics(String matchId) async {
    final response = await _client.dio.get(
      '/matches/v2/get-statistics',
      queryParameters: {'Eid': matchId, 'Category': 'soccer'},
    );
    return response.data as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> getPastMatches(String matchId) async {
    final response = await _client.dio.get(
      '/matches/v2/get-past-matches',
      queryParameters: {'Eid': matchId, 'Category': 'soccer'},
    );
    return response.data as Map<String, dynamic>;
  }
}