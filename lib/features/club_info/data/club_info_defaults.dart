import '../../../core/constants/api_endpoints.dart';
import '../../home/domain/entities/home_feed.dart';
import '../domain/entities/club_profile.dart';

abstract final class ClubInfoDefaults {
  static const ContactInfo contact = ContactInfo(
    address: 'المملكة العربية السعودية - محافظة رياض الخبراء - طريق الملك فهد',
    phone: '+966 53 525 5592',
    email: 'info@riyadhkhabrasc.com',
    hours: 'الأحد - الخميس، 8 صباحاً - 6 مساءً',
  );

  static const ClubProfile profile = ClubProfile(
    heroImageUrl: ApiEndpoints.aboutHeroImageUrl,
    contact: contact,
    aboutPageUrl: ApiEndpoints.aboutPageUrl,
    contactPageUrl: ApiEndpoints.contactPageUrl,
  );
}
