import 'package:equatable/equatable.dart';

import '../../../../core/utils/wp_json.dart';

class ClubMember extends Equatable {
  const ClubMember({
    required this.id,
    required this.name,
    required this.bioHtml,
    required this.imageUrl,
    required this.link,
    required this.taxIds,
    required this.taxNames,
  });

  final int id;
  final String name;
  final String bioHtml;
  final String? imageUrl;
  final String link;
  final List<int> taxIds;
  final List<String> taxNames;

  String? get membershipType => taxNames.isEmpty ? null : taxNames.first;

  factory ClubMember.fromJson(Map<String, dynamic> json) {
    final List<int> taxIds = (json['members_tax'] as List<dynamic>? ?? [])
        .whereType<int>()
        .toList();

    final Object? content = json['content'];
    final String bioHtml = content is Map && content['rendered'] is String
        ? content['rendered'] as String
        : '';

    return ClubMember(
      id: json['id'] as int? ?? 0,
      name: WpJson.rendered(json['title']),
      bioHtml: bioHtml,
      imageUrl: WpJson.featuredImageUrl(json),
      link: json['link'] as String? ?? '',
      taxIds: taxIds,
      taxNames: WpJson.categoryNames(json),
    );
  }

  @override
  List<Object?> get props => [
    id,
    name,
    bioHtml,
    imageUrl,
    link,
    taxIds,
    taxNames,
  ];
}
