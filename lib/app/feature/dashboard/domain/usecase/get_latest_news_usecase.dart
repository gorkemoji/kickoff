import 'package:kickoff/app/feature/dashboard/domain/entity/news_item.dart';
import 'package:kickoff/app/feature/dashboard/domain/repository/dashboard_news_repository.dart';

class GetLatestNewsUseCase {
  final DashboardNewsRepository _repository;
  const GetLatestNewsUseCase(this._repository);

  Future<List<NewsItem>> call() => _repository.getLatestNews();
}