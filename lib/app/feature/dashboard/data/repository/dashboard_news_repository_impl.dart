import 'package:flutter/foundation.dart';
import 'package:kickoff/app/feature/dashboard/data/datasource/dashboard_news_mock_datasource.dart';
import 'package:kickoff/app/feature/dashboard/data/datasource/dashboard_news_remote_datasource.dart';
import 'package:kickoff/app/feature/dashboard/domain/entity/news_item.dart';
import 'package:kickoff/app/feature/dashboard/domain/repository/dashboard_news_repository.dart';

class DashboardNewsRepositoryImpl implements DashboardNewsRepository {
  final DashboardNewsMockDataSource? mockDataSource;
  final DashboardNewsRemoteDataSource? remoteDataSource;
  final bool isMock;

  List<NewsItem>? _cachedNews;
  DateTime? _lastFetchTime;
  static const Duration _cacheTtl = Duration(minutes: 5);

  DashboardNewsRepositoryImpl({
    this.mockDataSource,
    this.remoteDataSource,
    required this.isMock,
  });

  @override
  Future<List<NewsItem>> getLatestNews({bool forceRefresh = false}) async {
    final now = DateTime.now();
    if (!forceRefresh && _cachedNews != null && _lastFetchTime != null) {
      if (now.difference(_lastFetchTime!) < _cacheTtl) {
        debugPrint('Loaded news from memory cache (TTL 5 mins).');
        return _cachedNews!;
      }
    }

    try {
      if (isMock) {
        final models = await mockDataSource!.getLatestNews();
        _cachedNews = models.map((m) => m.toEntity()).toList();
      } else {
        debugPrint('Fetching news from API...');
        final models = await remoteDataSource!.getLatestNews();
        _cachedNews = models.map((m) => m.toEntity()).toList();
      }
      _lastFetchTime = DateTime.now();
      return _cachedNews!;
    } catch (_) {
      if (_cachedNews != null) return _cachedNews!;
      final models = await mockDataSource!.getLatestNews();
      return models.map((m) => m.toEntity()).toList();
    }
  }
}