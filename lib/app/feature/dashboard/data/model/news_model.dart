import 'package:kickoff/app/feature/dashboard/domain/entity/news_item.dart';

class NewsModel {
  final String id;
  final String title;
  final String source;
  final String timeAgo;
  final String imageUrl;
  final DateTime? publishedAt;
  final String? newsUrl;

  NewsModel({
    required this.id,
    required this.title,
    required this.source,
    required this.timeAgo,
    required this.imageUrl,
    this.publishedAt,
    this.newsUrl,
  });

  factory NewsModel.fromJson(Map<String, dynamic> json) {
    final title = json['ttl']?.toString() ?? json['title']?.toString() ?? 'Football News';

    String source = json['oTtl']?.toString() ?? '';
    if (source.isEmpty && json['fd'] != null && json['fd'] is Map) source = json['fd']['ttl']?.toString() ?? '';
    if (source.isEmpty) source = json['source']?.toString() ?? 'Kickoff News';

    final imageUrl = json['tnUrl']?.toString() ?? json['imageUrl']?.toString() ?? '';

    String? newsUrl = json['cnUrl']?.toString() ?? json['url']?.toString() ?? json['link']?.toString() ?? json['NewsTag']?.toString();
    if (newsUrl != null && newsUrl.trim().isNotEmpty && !newsUrl.startsWith('http')) {
      newsUrl = 'https://www.livescore.com$newsUrl';
    }

    String timeAgo = 'Just now';
    DateTime? publishedAt;
    if (json['pbAt'] != null) {
      final pbAtInt = int.tryParse(json['pbAt'].toString());
      if (pbAtInt != null) {
        publishedAt = DateTime.fromMillisecondsSinceEpoch(pbAtInt);
        final diff = DateTime.now().difference(publishedAt).inHours.abs();
        timeAgo = '${diff > 0 ? diff : 1}h ago';
      }
    } else if (json['timeAgo'] != null) {
      timeAgo = json['timeAgo'].toString();
    }

    return NewsModel(
      id: json['id']?.toString() ?? '',
      title: title,
      source: source,
      timeAgo: timeAgo,
      imageUrl: imageUrl,
      publishedAt: publishedAt,
      newsUrl: newsUrl,
    );
  }

  NewsItem toEntity() => NewsItem(
        id: id,
        title: title,
        source: source,
        timeAgo: timeAgo,
        imageUrl: imageUrl,
        publishedAt: publishedAt,
        newsUrl: newsUrl,
      );
}
