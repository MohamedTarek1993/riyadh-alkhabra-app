import '../../../../core/constants/api_endpoints.dart';
import '../../../../core/network/wordpress_api.dart';
import '../parsers/app_settings_snapshot.dart';

class AppSettingsLoader {
  AppSettingsLoader(this._api);

  final WordpressApi _api;

  Future<AppSettingsSnapshot> load() async {
    try {
      final Map<String, dynamic> json = await _api.getMap(
        ApiEndpoints.appSettings,
        query: {'lang': 'ar'},
      );
      return AppSettingsSnapshot.fromJson(json);
    } catch (_) {
      return AppSettingsSnapshot.fallback();
    }
  }
}
