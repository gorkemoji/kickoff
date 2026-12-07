import 'package:kickoff/app/feature/dashboard/domain/entity/news_item.dart';

abstract class DashboardNewsRepository {
  Future<List<NewsItem>> getLatestNews();
}
