import 'package:equatable/equatable.dart';

import '../../../../core/utils/wp_json.dart';

class ClubProduct extends Equatable {
  const ClubProduct({
    required this.id,
    required this.title,
    required this.imageUrl,
    required this.link,
  });

  final int id;
  final String title;
  final String? imageUrl;
  final String link;

  factory ClubProduct.fromJson(Map<String, dynamic> json) {
    return ClubProduct(
      id: json['id'] as int? ?? 0,
      title: WpJson.rendered(json['title']),
      imageUrl: WpJson.featuredImageUrl(json),
      link: json['link'] as String? ?? '',
    );
  }

  @override
  List<Object?> get props => [id, title, imageUrl, link];
}
