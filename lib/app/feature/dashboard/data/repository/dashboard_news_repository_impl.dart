import 'package:kickoff/app/feature/dashboard/data/datasource/dashboard_news_mock_datasource.dart';
import 'package:kickoff/app/feature/dashboard/data/datasource/dashboard_news_remote_datasource.dart';
import 'package:kickoff/app/feature/dashboard/domain/entity/news_item.dart';
import 'package:kickoff/app/feature/dashboard/domain/repository/dashboard_news_repository.dart';

class DashboardNewsRepositoryImpl implements DashboardNewsRepository {
  final DashboardNewsMockDataSource? mockDataSource;
  final DashboardNewsRemoteDataSource? remoteDataSource;
  final bool isMock;

  DashboardNewsRepositoryImpl({this.mockDataSource, this.remoteDataSource, required this.isMock});

  @override
  Future<List<NewsItem>> getLatestNews() async {
    try {
      if (isMock) {
        final models = await mockDataSource!.getLatestNews();
        return models.map((m) => m.toEntity()).toList();
      } else {
        final models = await remoteDataSource!.getLatestNews();
        return models.map((m) => m.toEntity()).toList();
      }
    } catch (_) {
      final models = await mockDataSource!.getLatestNews();
      return models.map((m) => m.toEntity()).toList();
    }
  }
}