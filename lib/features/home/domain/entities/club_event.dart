import 'package:equatable/equatable.dart';

import '../../../../core/utils/wp_json.dart';

class ClubEvent extends Equatable {
  const ClubEvent({
    required this.id,
    required this.title,
    required this.description,
    required this.contentHtml,
    required this.imageUrl,
    required this.publishedAt,
    required this.link,
    this.eventDate,
    this.eventTime,
    this.venue,
    this.listedAsPast,
  });

  final int id;
  final String title;
  final String description;
  final String contentHtml;
  final String? imageUrl;
  final DateTime? publishedAt;
  final String link;
  final DateTime? eventDate;
  final String? eventTime;
  final String? venue;
  final bool? listedAsPast;

  DateTime? get displayDate => eventDate ?? publishedAt;

  bool get isPast {
    if (listedAsPast != null) {
      return listedAsPast!;
    }
    final DateTime? date = eventDate;
    if (date == null) {
      return false;
    }
    final DateTime local = date.toLocal();
    final DateTime eventDay = DateTime(local.year, local.month, local.day);
    final DateTime now = DateTime.now();
    final DateTime today = DateTime(now.year, now.month, now.day);
    return eventDay.isBefore(today);
  }

  ClubEvent copyWith({
    DateTime? eventDate,
    String? eventTime,
    String? venue,
    String? imageUrl,
    bool? listedAsPast,
  }) {
    return ClubEvent(
      id: id,
      title: title,
      description: description,
      contentHtml: contentHtml,
      imageUrl: imageUrl ?? this.imageUrl,
      publishedAt: publishedAt,
      link: link,
      eventDate: eventDate ?? this.eventDate,
      eventTime: eventTime ?? this.eventTime,
      venue: venue ?? this.venue,
      listedAsPast: listedAsPast ?? this.listedAsPast,
    );
  }

  factory ClubEvent.fromJson(Map<String, dynamic> json) {
    return ClubEvent(
      id: json['id'] as int? ?? 0,
      title: WpJson.rendered(json['title']),
      description: WpJson.rendered(json['content']),
      contentHtml: WpJson.renderedHtml(json['content']),
      imageUrl: WpJson.featuredImageUrl(json),
      publishedAt: WpJson.parseDate(json['date']),
      link: json['link'] as String? ?? '',
      eventDate: WpJson.parseDate(
        WpJson.firstString(json, const [
          'event_date',
          'event-date',
          'eventDate',
        ]),
      ),
      eventTime: WpJson.firstString(json, const [
        'event_time',
        'event-time',
        'eventTime',
      ]),
      venue: WpJson.firstString(json, const [
        'event_location',
        'event-location',
        'venue',
        'location',
      ]),
    );
  }

  @override
  List<Object?> get props => [
    id,
    title,
    description,
    contentHtml,
    imageUrl,
    publishedAt,
    link,
    eventDate,
    eventTime,
    venue,
    listedAsPast,
  ];
}
