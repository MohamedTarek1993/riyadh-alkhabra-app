import '../../../../core/network/wordpress_api.dart';
import '../../domain/entities/news_category.dart';
import '../../domain/entities/news_post.dart';

class NewsRemoteDataSource {
  NewsRemoteDataSource(this._api);

  final WordpressApi _api;

  Future<List<NewsCategory>> fetchCategories() async {
    final List<dynamic> raw = await _api.getCategories();
    return raw
        .whereType<Map>()
        .map((item) => NewsCategory.fromJson(Map<String, dynamic>.from(item)))
        .where((category) => category.id != 0 && category.name.isNotEmpty)
        .toList();
  }

  Future<List<NewsPost>> fetchPosts({
    int page = 1,
    int perPage = 10,
    int? categoryId,
    String? search,
  }) async {
    final List<dynamic> raw = await _api.getPosts(
      page: page,
      perPage: perPage,
      categoryId: categoryId,
      search: search,
    );
    return raw
        .whereType<Map>()
        .map((item) => NewsPost.fromJson(Map<String, dynamic>.from(item)))
        .where((post) => post.id != 0 && post.title.isNotEmpty)
        .toList();
  }

  Future<NewsPost> fetchPost(int id) async {
    final Map<String, dynamic> raw = await _api.getPost(id);
    return NewsPost.fromJson(raw);
  }
}
