import 'package:equatable/equatable.dart';

import '../../../../core/utils/wp_json.dart';

class JobOpening extends Equatable {
  const JobOpening({
    required this.id,
    required this.title,
    this.imageUrl,
    this.excerpt,
  });

  final int id;
  final String title;
  final String? imageUrl;
  final String? excerpt;

  factory JobOpening.fromJson(Map<String, dynamic> json) {
    final String excerpt = WpJson.rendered(json['excerpt']);
    return JobOpening(
      id: json['id'] is int ? json['id'] as int : 0,
      title: WpJson.rendered(json['title']),
      imageUrl: WpJson.featuredImageUrl(json),
      excerpt: excerpt.isEmpty ? null : excerpt,
    );
  }

  @override
  List<Object?> get props => [id, title, imageUrl, excerpt];
}
