import 'package:equatable/equatable.dart';

import '../../../news/domain/entities/news_post.dart';
import 'club_event.dart';
import 'club_product.dart';

class SportTeamItem extends Equatable {
  const SportTeamItem({
    required this.title,
    required this.subtitle,
    required this.icon,
  });

  final String title;
  final String subtitle;
  final String icon;

  @override
  List<Object?> get props => [title, subtitle, icon];
}

class MembershipPlan extends Equatable {
  const MembershipPlan({
    required this.id,
    required this.title,
    required this.priceLabel,
    required this.perks,
    this.highlighted = false,
  });

  final String id;
  final String title;
  final String priceLabel;
  final List<String> perks;
  final bool highlighted;

  @override
  List<Object?> get props => [id, title, priceLabel, perks, highlighted];
}

class ContactInfo extends Equatable {
  const ContactInfo({
    required this.address,
    required this.phone,
    required this.email,
    required this.hours,
  });

  final String address;
  final String phone;
  final String email;
  final String hours;

  @override
  List<Object?> get props => [address, phone, email, hours];
}

class HomeFeed extends Equatable {
  const HomeFeed({
    required this.news,
    required this.events,
    required this.products,
    required this.teams,
    required this.memberships,
    required this.contact,
    required this.contactTitle,
    required this.statsYears,
    required this.statsClients,
    required this.heroBadge,
    required this.heroTitle,
    required this.heroBody,
    required this.sportsTitle,
    required this.sportsBody,
  });

  final List<NewsPost> news;
  final List<ClubEvent> events;
  final List<ClubProduct> products;
  final List<SportTeamItem> teams;
  final List<MembershipPlan> memberships;
  final ContactInfo contact;
  final String contactTitle;
  final String statsYears;
  final String statsClients;
  final String heroBadge;
  final String heroTitle;
  final String heroBody;
  final String sportsTitle;
  final String sportsBody;

  @override
  List<Object?> get props => [
    news,
    events,
    products,
    teams,
    memberships,
    contact,
    contactTitle,
    statsYears,
    statsClients,
    heroBadge,
    heroTitle,
    heroBody,
    sportsTitle,
    sportsBody,
  ];
}
