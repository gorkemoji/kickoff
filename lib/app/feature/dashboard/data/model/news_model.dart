import 'package:kickoff/app/feature/dashboard/domain/entity/news_item.dart';

class NewsModel {
  final String id;
  final String title;
  final String source;
  final String timeAgo;
  final String imageUrl;

  NewsModel({required this.id, required this.title,
    required this.source, required this.timeAgo, required this.imageUrl,
  });

  factory NewsModel.fromJson(Map<String, dynamic> json) {
    final title = json['ttl']?.toString() ?? json['title']?.toString() ?? 'Football News';

    String source = json['oTtl']?.toString() ?? '';
    if (source.isEmpty && json['fd'] != null && json['fd'] is Map) source = json['fd']['ttl']?.toString() ?? '';
    if (source.isEmpty) source = json['source']?.toString() ?? 'Kickoff News';

    final imageUrl = json['tnUrl']?.toString() ?? json['imageUrl']?.toString() ?? '';

    String timeAgo = 'Just now';
    if (json['pbAt'] != null) {
      final pbAtInt = int.tryParse(json['pbAt'].toString());
      if (pbAtInt != null) {
        final date = DateTime.fromMillisecondsSinceEpoch(pbAtInt);
        final diff = DateTime.now().difference(date).inHours.abs();
        timeAgo = '${diff > 0 ? diff : 1}h ago';
      }
    } else if (json['timeAgo'] != null) { timeAgo = json['timeAgo'].toString(); }

    return NewsModel(
      id: json['id']?.toString() ?? '',
      title: title,
      source: source,
      timeAgo: timeAgo,
      imageUrl: imageUrl,
    );
  }

  NewsItem toEntity() => NewsItem(
    id: id,
    title: title,
    source: source,
    timeAgo: timeAgo,
    imageUrl: imageUrl,
  );
}