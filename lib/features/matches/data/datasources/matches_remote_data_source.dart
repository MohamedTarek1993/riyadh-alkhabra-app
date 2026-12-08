import '../../../../core/constants/api_endpoints.dart';
import '../../../../core/network/wordpress_api.dart';
import '../../../home/domain/entities/club_event.dart';
import '../parsers/events_listing_parser.dart';

class MatchesRemoteDataSource {
  MatchesRemoteDataSource(this._api);

  final WordpressApi _api;

  Future<List<ClubEvent>> fetchEvents({int perPage = 20}) async {
    final List<dynamic> raw = await _api.getEvents(perPage: perPage);
    final List<ClubEvent> events = raw
        .whereType<Map>()
        .map((item) => ClubEvent.fromJson(Map<String, dynamic>.from(item)))
        .where((event) => event.id != 0 && event.title.isNotEmpty)
        .toList();

    try {
      final String html = await _loadEventsHtml();
      final Map<int, EventListingExtras> extras = EventsListingParser.parse(
        html,
      );
      return events.map((event) {
        final EventListingExtras? extra = extras[event.id];
        if (extra == null) {
          return event;
        }
        return event.copyWith(
          eventDate: extra.eventDate,
          eventTime: extra.eventTime,
          venue: extra.venue,
          listedAsPast: extra.listedAsPast,
        );
      }).toList();
    } catch (_) {
      return events;
    }
  }

  Future<ClubEvent> fetchEvent(int id) async {
    final Map<String, dynamic> raw = await _api.getEvent(id);
    ClubEvent event = ClubEvent.fromJson(raw);
    try {
      final String html = await _loadEventsHtml();
      final EventListingExtras? extra = EventsListingParser.parse(html)[id];
      if (extra != null) {
        event = event.copyWith(
          eventDate: extra.eventDate,
          eventTime: extra.eventTime,
          venue: extra.venue,
          listedAsPast: extra.listedAsPast,
        );
      }
    } catch (_) {}
    return event;
  }

  Future<String> _loadEventsHtml() async {
    try {
      return await _api.getHtml(ApiEndpoints.eventsArchiveUrl);
    } catch (_) {
      return _api.getHtml(ApiEndpoints.eventsArchiveUrlEncoded);
    }
  }
}
