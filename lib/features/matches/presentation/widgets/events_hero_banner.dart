import 'package:flutter/material.dart';

import '../../../../core/constants/api_endpoints.dart';
import '../../../../core/widgets/page_hero_banner.dart';

class EventsHeroBanner extends StatelessWidget {
  const EventsHeroBanner({
    super.key,
    required this.badge,
    required this.title,
    required this.subtitle,
  });

  final String badge;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return PageHeroBanner(
      imageUrl: ApiEndpoints.eventsHeroImageUrl,
      badge: badge,
      title: title,
      subtitle: subtitle,
    );
  }
}
