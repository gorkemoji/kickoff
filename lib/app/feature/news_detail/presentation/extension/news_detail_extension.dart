import 'package:kickoff/app/feature/dashboard/domain/entity/news_item.dart';
import 'package:kickoff/app/feature/news_detail/presentation/view/news_detail_view.dart';
import 'package:material_ui/material_ui.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

extension NewsDetailExtension on NewsDetailView {
  Future<void> openWebNews(String url) async {
    final uri = Uri.parse(url);
    try {
      final launched = await launchUrl(uri, mode: LaunchMode.externalApplication);
      if (!launched) {
        await launchUrl(uri, mode: LaunchMode.platformDefault);
      }
    } catch (e) {
      debugPrint('Error launching web URL: $e');
    }
  }

  void shareNews(NewsItem news) {
    final shareContent = '${news.title}\n${news.newsUrl ?? news.imageUrl}';
    // ignore: deprecated_member_use
    Share.share(shareContent);
  }
}