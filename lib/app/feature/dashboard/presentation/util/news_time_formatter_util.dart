import 'package:kickoff/app/feature/dashboard/domain/entity/news_item.dart';
import 'package:material_ui/material_ui.dart';

class NewsTimeFormatterUtil {
  static String formatTime(BuildContext context, NewsItem news) {
    final lang = Localizations.localeOf(context).languageCode;
    final isTr = lang == 'tr';

    if (news.publishedAt != null) {
      final diff = DateTime.now().difference(news.publishedAt!).abs();
      if (diff.inMinutes < 60) {
        final min = diff.inMinutes > 0 ? diff.inMinutes : 1;
        return isTr ? '$min dk' : '${min}m';
      } else if (diff.inHours < 24) {
        return isTr ? '${diff.inHours} sa' : '${diff.inHours}h';
      } else {
        return isTr ? '${diff.inDays} g' : '${diff.inDays}d';
      }
    }

    final clean = news.timeAgo.replaceAll('ago', '').trim();
    if (clean.endsWith('h')) {
      final num = clean.replaceAll('h', '').trim();
      return isTr ? '$num sa' : '${num}h';
    } else if (clean.endsWith('m')) {
      final num = clean.replaceAll('m', '').trim();
      return isTr ? '$num dk' : '${num}m';
    } else if (clean.endsWith('d')) {
      final num = clean.replaceAll('d', '').trim();
      return isTr ? '$num g' : '${num}d';
    }

    return news.timeAgo;
  }
}