import 'package:equatable/equatable.dart';

class NewsItem extends Equatable {
  final String id;
  final String title;
  final String source;
  final String timeAgo;
  final String imageUrl;
  final DateTime? publishedAt;
  final String? newsUrl;

  const NewsItem({
    required this.id,
    required this.title,
    required this.source,
    required this.timeAgo,
    required this.imageUrl,
    this.publishedAt,
    this.newsUrl,
  });

  @override
  List<Object?> get props => [id, title, source, timeAgo, imageUrl, publishedAt, newsUrl];
}