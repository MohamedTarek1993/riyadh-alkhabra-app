import '../utils/html_parsers.dart';

abstract final class WpJson {
  static String rendered(Object? field) {
    if (field is Map && field['rendered'] is String) {
      return HtmlParsers.stripTags(field['rendered'] as String);
    }
    if (field is String) {
      return HtmlParsers.stripTags(field);
    }
    return '';
  }

  static String renderedHtml(Object? field) {
    if (field is Map && field['rendered'] is String) {
      return field['rendered'] as String;
    }
    if (field is String) {
      return field;
    }
    return '';
  }

  static String? firstString(Map<String, dynamic> json, List<String> keys) {
    for (final Object? source in [json['acf'], json['meta'], json]) {
      if (source is! Map) {
        continue;
      }
      for (final String key in keys) {
        final Object? value = source[key];
        if (value is String && value.trim().isNotEmpty) {
          return value.trim();
        }
      }
    }
    return null;
  }

  static String? featuredImageUrl(Map<String, dynamic> json) {
    final Object? embedded = json['_embedded'];
    if (embedded is! Map) {
      return null;
    }
    final Object? media = embedded['wp:featuredmedia'];
    if (media is! List || media.isEmpty) {
      return null;
    }
    final Object? first = media.first;
    if (first is Map && first['source_url'] is String) {
      return first['source_url'] as String;
    }
    return null;
  }

  static DateTime? parseDate(Object? value) {
    if (value is! String || value.isEmpty) {
      return null;
    }
    return DateTime.tryParse(value);
  }

  static List<String> categoryNames(Map<String, dynamic> json) {
    final Object? embedded = json['_embedded'];
    if (embedded is! Map) {
      return const [];
    }
    final Object? terms = embedded['wp:term'];
    if (terms is! List || terms.isEmpty) {
      return const [];
    }
    final Object? firstGroup = terms.first;
    if (firstGroup is! List) {
      return const [];
    }
    return firstGroup
        .whereType<Map>()
        .map((term) => term['name'])
        .whereType<String>()
        .where((name) => name.trim().isNotEmpty)
        .toList();
  }
}
