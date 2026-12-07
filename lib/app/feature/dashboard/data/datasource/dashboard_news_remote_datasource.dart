import 'package:kickoff/app/feature/dashboard/data/model/news_model.dart';
import 'package:kickoff/core/network/dio_client.dart';

class DashboardNewsRemoteDataSource {
  final DioClient _client;
  DashboardNewsRemoteDataSource(this._client);

  Future<List<NewsModel>> getLatestNews({String participantIds = '291,189,4452', bool bet = false}) async {
    final response = await _client.dio.get(
      '/news/v3/list',
      queryParameters: {
        'bet': bet.toString(),
        'participantIds': participantIds,
      },
    );

    final json = response.data as Map<String, dynamic>? ?? {};
    final cmb = json['cmb'] as Map<String, dynamic>?;
    final art = cmb?['art'] as Map<String, dynamic>?;
    final items = art?['itms'] as List<dynamic>? ?? [];

    final newsList = <NewsModel>[];
    for (final raw in items) {
      if (raw is Map<String, dynamic>) newsList.add(NewsModel.fromJson(raw));
    }

    return newsList;
  }
}