import '../../../../core/network/wordpress_api.dart';
import '../../../news/domain/entities/news_post.dart';
import '../../domain/entities/club_event.dart';
import '../../domain/entities/club_product.dart';
import '../../domain/entities/home_feed.dart';
import '../parsers/app_settings_snapshot.dart';
import 'app_settings_loader.dart';

class HomeRemoteDataSource {
  HomeRemoteDataSource(this._api, this._settings);

  final WordpressApi _api;
  final AppSettingsLoader _settings;

  Future<HomeFeed> fetchHomeFeed() async {
    final List<dynamic> posts = await _api.getPosts(perPage: 6);
    final List<dynamic> eventJson = await _api.getEvents(perPage: 4);
    final List<dynamic> productJson = await _api.getProducts(perPage: 4);
    final AppSettingsSnapshot settings = await _settings.load();

    final news = posts
        .whereType<Map>()
        .map((item) => NewsPost.fromJson(Map<String, dynamic>.from(item)))
        .where((post) => post.id != 0 && post.title.isNotEmpty)
        .toList();

    final events = eventJson
        .whereType<Map>()
        .map((item) => ClubEvent.fromJson(Map<String, dynamic>.from(item)))
        .where((event) => event.id != 0 && event.title.isNotEmpty)
        .toList();

    final products = productJson
        .whereType<Map>()
        .map((item) => ClubProduct.fromJson(Map<String, dynamic>.from(item)))
        .where((product) => product.id != 0 && product.title.isNotEmpty)
        .toList();

    return HomeFeed(
      news: news,
      events: events,
      products: products,
      teams: settings.teams,
      memberships: settings.memberships,
      contact: settings.contact,
      contactTitle: settings.contactTitle,
      statsYears: settings.statsYears,
      statsClients: settings.statsClients,
      heroBadge: settings.heroBadge,
      heroTitle: settings.heroTitle,
      heroBody: settings.heroBody,
      sportsTitle: settings.sportsTitle,
      sportsBody: settings.sportsBody,
    );
  }
}
