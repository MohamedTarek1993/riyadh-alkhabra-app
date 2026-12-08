class EventListingExtras {
  const EventListingExtras({
    this.eventDate,
    this.eventTime,
    this.venue,
    this.listedAsPast = false,
  });

  final DateTime? eventDate;
  final String? eventTime;
  final String? venue;
  final bool listedAsPast;
}

abstract final class EventsListingParser {
  static final RegExp _blockPattern = RegExp(
    r'data-post-id="(\d+)"([\s\S]*?)(?=data-post-id="\d+"|$)',
  );

  static Map<int, EventListingExtras> parse(String html) {
    final int pastIndex = html.indexOf('past-events');
    final String upcomingHtml = pastIndex == -1
        ? html
        : html.substring(0, pastIndex);
    final String pastHtml = pastIndex == -1 ? '' : html.substring(pastIndex);

    final Map<int, EventListingExtras> extras = {};
    extras.addAll(_parseBlocks(upcomingHtml, listedAsPast: false));
    extras.addAll(_parseBlocks(pastHtml, listedAsPast: true));
    return extras;
  }

  static Map<int, EventListingExtras> _parseBlocks(
    String html, {
    required bool listedAsPast,
  }) {
    final Map<int, EventListingExtras> extras = {};
    for (final Match match in _blockPattern.allMatches(html)) {
      final int? id = int.tryParse(match.group(1) ?? '');
      if (id == null) {
        continue;
      }
      final String block = match.group(2) ?? '';
      extras[id] = EventListingExtras(
        eventDate: DateTime.tryParse(_first(_datePattern, block) ?? ''),
        eventTime: _first(_timePattern, block),
        venue: _first(_venuePattern, block),
        listedAsPast: listedAsPast,
      );
    }
    return extras;
  }

  static final RegExp _datePattern = RegExp(
    r'e-date[\s\S]{0,500}?jet-listing-dynamic-field__content"\s*>([^<]+)',
  );
  static final RegExp _timePattern = RegExp(
    r'e-time[\s\S]{0,300}?elementor-heading-title[^>]*>([^<]+)',
  );
  static final RegExp _venuePattern = RegExp(
    r'elementor-icon-list-text">([^<]+)',
  );

  static String? _first(RegExp pattern, String source) {
    final Match? match = pattern.firstMatch(source);
    final String? value = match?.group(1)?.trim();
    if (value == null || value.isEmpty) {
      return null;
    }
    return value;
  }
}
