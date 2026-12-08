import '../../../../core/constants/api_endpoints.dart';
import '../../../../core/network/wordpress_api.dart';
import '../../../../core/utils/wp_json.dart';
import '../../../home/data/datasources/app_settings_loader.dart';
import '../../../home/data/parsers/app_settings_snapshot.dart';
import '../../../home/domain/entities/home_feed.dart';
import '../../domain/entities/club_profile.dart';
import '../club_info_defaults.dart';
import '../parsers/club_pages_parser.dart';

class ClubInfoRemoteDataSource {
  ClubInfoRemoteDataSource(this._api, this._settings);

  final WordpressApi _api;
  final AppSettingsLoader _settings;

  Future<ClubProfile> fetchClubProfile() async {
    String heroImageUrl = ClubInfoDefaults.profile.heroImageUrl;
    ContactInfo contact = ClubInfoDefaults.contact;

    final results = await Future.wait([
      _loadPage(
        slug: ApiEndpoints.aboutPageSlug,
        fallbackId: ApiEndpoints.aboutPageId,
      ),
      _loadPage(
        slug: ApiEndpoints.contactPageSlug,
        fallbackId: ApiEndpoints.contactPageId,
      ),
      _settings.load(),
    ]);

    final Map<String, dynamic>? about = results[0] as Map<String, dynamic>?;
    final Map<String, dynamic>? contactPage =
        results[1] as Map<String, dynamic>?;
    final AppSettingsSnapshot settings = results[2] as AppSettingsSnapshot;

    if (about != null) {
      final String html = WpJson.renderedHtml(about['content']);
      heroImageUrl =
          WpJson.featuredImageUrl(about) ??
          ClubPagesParser.heroImageUrl(html) ??
          heroImageUrl;
    }

    if (!settings.fromRemote && contactPage != null) {
      final String html = WpJson.renderedHtml(contactPage['content']);
      contact = ClubPagesParser.parseContact(html, contact);
    }

    if (settings.fromRemote) {
      contact = settings.contact;
    }

    return ClubProfile(
      heroImageUrl: heroImageUrl,
      contact: contact,
      aboutPageUrl: ApiEndpoints.aboutPageUrl,
      contactPageUrl: ApiEndpoints.contactPageUrl,
    );
  }

  Future<Map<String, dynamic>?> _loadPage({
    required String slug,
    required int fallbackId,
  }) async {
    try {
      return await _api.getPageBySlug(slug);
    } catch (_) {
      try {
        return await _api.getPage(fallbackId);
      } catch (_) {
        return null;
      }
    }
  }
}
