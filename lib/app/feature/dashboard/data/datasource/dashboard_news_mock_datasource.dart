import 'package:kickoff/app/feature/dashboard/data/model/news_model.dart';
import 'package:kickoff/core/storage/fixture_reader.dart';

class DashboardNewsMockDataSource {
  Future<List<NewsModel>> getLatestNews() async {
    try {
      final json = await FixtureReader.getJson('news_by_team_id.json');
      final cmb = json['cmb'] as Map<String, dynamic>?;
      final art = cmb?['art'] as Map<String, dynamic>?;
      final items = art?['itms'] as List<dynamic>? ?? [];

      final newsList = <NewsModel>[];
      for (final raw in items) {
        if (raw is Map<String, dynamic>) newsList.add(NewsModel.fromJson(raw));
      }

      return newsList.isNotEmpty ? newsList : _fallbackNews();
    } catch (_) { return _fallbackNews(); }
  }

  List<NewsModel> _fallbackNews() {
    return [
      NewsModel(
        id: '1',
        title: 'Italy international Miretti scores surprising Besiktas hat-trick',
        source: 'Football Italia',
        timeAgo: '2h ago',
        imageUrl: 'https://icdn.football-italia.net/wp-content/uploads/2026/12/Miretti-Besiktas-celebrate.jpg',
      ),
      NewsModel(
        id: '2',
        title: 'AEK Athens-Galatasaray Statistical Preview',
        source: 'WhoScored.com',
        timeAgo: '4h ago',
        imageUrl: 'https://assets.goal.com/images/v3/imago-sport-1086855571/crop/MM5DKMBQGQ5DEOBRGU5G433XMU5DAORSGYYQ====/imago-image.jpeg',
      ),
      NewsModel(
        id: '3',
        title: 'Nottingham Forest weigh January moves as Archie Brown race heats up',
        source: 'LiveScore Desk',
        timeAgo: '6h ago',
        imageUrl: 'https://images-news.livescore.com/u47hn5mzoiuo/4H45y0ylcTdfgPWNKd2ySU/39e0b3a4ef1844edd2e53f45ebaa5441/GettyImages-2307420044.jpg?w=1306&q=50&fm=webp',
      ),
    ];
  }
}