import 'package:equatable/equatable.dart';

import '../../../../core/utils/wp_json.dart';

class NewsPost extends Equatable {
  const NewsPost({
    required this.id,
    required this.title,
    required this.excerpt,
    required this.contentHtml,
    required this.imageUrl,
    required this.publishedAt,
    required this.link,
    required this.categoryIds,
    required this.categoryNames,
  });

  final int id;
  final String title;
  final String excerpt;
  final String contentHtml;
  final String? imageUrl;
  final DateTime? publishedAt;
  final String link;
  final List<int> categoryIds;
  final List<String> categoryNames;

  String? get primaryCategory =>
      categoryNames.isEmpty ? null : categoryNames.first;

  factory NewsPost.fromJson(Map<String, dynamic> json) {
    final List<int> categoryIds = (json['categories'] as List<dynamic>? ?? [])
        .whereType<int>()
        .toList();

    return NewsPost(
      id: json['id'] as int? ?? 0,
      title: WpJson.rendered(json['title']),
      excerpt: WpJson.rendered(json['excerpt']),
      contentHtml: _rawRendered(json['content']),
      imageUrl: WpJson.featuredImageUrl(json),
      publishedAt: WpJson.parseDate(json['date']),
      link: json['link'] as String? ?? '',
      categoryIds: categoryIds,
      categoryNames: WpJson.categoryNames(json),
    );
  }

  static String _rawRendered(Object? field) {
    if (field is Map && field['rendered'] is String) {
      return field['rendered'] as String;
    }
    if (field is String) {
      return field;
    }
    return '';
  }

  @override
  List<Object?> get props => [
    id,
    title,
    excerpt,
    contentHtml,
    imageUrl,
    publishedAt,
    link,
    categoryIds,
    categoryNames,
  ];
}
