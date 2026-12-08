import 'package:equatable/equatable.dart';

import '../../../home/domain/entities/home_feed.dart';

class ClubProfile extends Equatable {
  const ClubProfile({
    required this.heroImageUrl,
    required this.contact,
    required this.aboutPageUrl,
    required this.contactPageUrl,
  });

  final String heroImageUrl;
  final ContactInfo contact;
  final String aboutPageUrl;
  final String contactPageUrl;

  @override
  List<Object?> get props => [
    heroImageUrl,
    contact,
    aboutPageUrl,
    contactPageUrl,
  ];
}
