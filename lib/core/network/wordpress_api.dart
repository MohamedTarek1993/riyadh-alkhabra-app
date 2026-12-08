import 'package:dio/dio.dart';

import '../constants/api_endpoints.dart';
import 'wordpress_exception.dart';

/// Thin WordPress REST wrapper. Feature datasources call this instead of Dio.
class WordpressApi {
  WordpressApi(this._dio);

  final Dio _dio;

  Future<List<dynamic>> getList(
    String path, {
    Map<String, dynamic>? query,
    CancelToken? cancelToken,
  }) async {
    final Response<dynamic> response = await _get(
      path,
      query: query,
      cancelToken: cancelToken,
    );
    final dynamic data = response.data;
    if (data is List<dynamic>) {
      return data;
    }
    throw const WordpressException(message: 'تعذر قراءة بيانات ووردبريس');
  }

  Future<Map<String, dynamic>> getMap(
    String path, {
    Map<String, dynamic>? query,
    CancelToken? cancelToken,
  }) async {
    final Response<dynamic> response = await _get(
      path,
      query: query,
      cancelToken: cancelToken,
    );
    final dynamic data = response.data;
    if (data is Map<String, dynamic>) {
      return data;
    }
    throw const WordpressException(message: 'تعذر قراءة بيانات ووردبريس');
  }

  Future<List<dynamic>> getPosts({
    int page = 1,
    int perPage = 10,
    int? categoryId,
    String? search,
    bool embed = true,
    CancelToken? cancelToken,
  }) {
    return getList(
      ApiEndpoints.posts,
      query: {
        'page': page,
        'per_page': perPage,
        if (embed) '_embed': 1,
        'categories': ?categoryId,
        if (search?.isNotEmpty ?? false) 'search': search,
      },
      cancelToken: cancelToken,
    );
  }

  Future<Map<String, dynamic>> getPost(int id, {bool embed = true}) {
    return getMap(
      '${ApiEndpoints.posts}/$id',
      query: {if (embed) '_embed': '1'},
    );
  }

  Future<List<dynamic>> getCategories({int perPage = 50}) {
    return getList(
      ApiEndpoints.categories,
      query: {'per_page': perPage, 'hide_empty': 1},
    );
  }

  Future<List<dynamic>> getPages({int page = 1, int perPage = 20}) {
    return getList(
      ApiEndpoints.pages,
      query: {'page': page, 'per_page': perPage, '_embed': '1'},
    );
  }

  Future<Map<String, dynamic>> getPage(int id) {
    return getMap('${ApiEndpoints.pages}/$id', query: {'_embed': '1'});
  }

  Future<Map<String, dynamic>> getPageBySlug(String slug) async {
    final List<dynamic> raw = await getList(
      ApiEndpoints.pages,
      query: {'slug': slug, '_embed': '1'},
    );
    if (raw.isEmpty || raw.first is! Map) {
      throw const WordpressException(
        message: 'تعذر قراءة بيانات ووردبريس',
        statusCode: 404,
      );
    }
    return Map<String, dynamic>.from(raw.first as Map);
  }

  Future<List<dynamic>> getMedia({int page = 1, int perPage = 20}) {
    return getList(
      ApiEndpoints.media,
      query: {'page': page, 'per_page': perPage},
    );
  }

  Future<List<dynamic>> getEvents({int page = 1, int perPage = 10}) {
    return getList(
      ApiEndpoints.events,
      query: {'page': page, 'per_page': perPage, '_embed': '1'},
    );
  }

  Future<Map<String, dynamic>> getEvent(int id) {
    return getMap('${ApiEndpoints.events}/$id', query: {'_embed': '1'});
  }

  Future<String> getHtml(String url) async {
    try {
      final Response<String> response = await _dio.get<String>(
        url,
        options: Options(
          responseType: ResponseType.plain,
          headers: {Headers.acceptHeader: 'text/html'},
        ),
      );
      return response.data ?? '';
    } on DioException catch (error) {
      throw mapDioException(error);
    }
  }

  Future<List<dynamic>> getProducts({int page = 1, int perPage = 10}) {
    return getList(
      ApiEndpoints.products,
      query: {'page': page, 'per_page': perPage, '_embed': '1'},
    );
  }

  Future<List<dynamic>> getMembers({
    int page = 1,
    int perPage = 50,
    int? membersTaxId,
    String? search,
  }) {
    return getList(
      ApiEndpoints.members,
      query: {
        'page': page,
        'per_page': perPage,
        '_embed': 1,
        'members_tax': ?membersTaxId,
        if (search?.isNotEmpty ?? false) 'search': search,
      },
    );
  }

  Future<Map<String, dynamic>> getMember(int id) {
    return getMap('${ApiEndpoints.members}/$id', query: {'_embed': 1});
  }

  Future<List<dynamic>> getMembersTax({int perPage = 50}) {
    return getList(
      ApiEndpoints.membersTax,
      query: {'per_page': perPage, 'hide_empty': 1},
    );
  }

  Future<List<dynamic>> getJobs({int page = 1, int perPage = 10}) {
    return getList(
      ApiEndpoints.jobs,
      query: {'page': page, 'per_page': perPage, '_embed': 1},
    );
  }

  Future<Map<String, dynamic>> postMap(
    String path, {
    Map<String, dynamic>? data,
  }) async {
    try {
      final Response<dynamic> response = await _dio.post<dynamic>(
        path,
        data: data,
      );
      return _asMap(response.data);
    } on DioException catch (error) {
      throw mapDioException(error);
    }
  }

  Future<Map<String, dynamic>> postForm(String url, FormData data) async {
    try {
      final Response<dynamic> response = await _dio.post<dynamic>(
        url,
        data: data,
      );
      return _asMap(response.data);
    } on DioException catch (error) {
      throw mapDioException(error);
    }
  }

  Map<String, dynamic> _asMap(dynamic body) {
    if (body is Map<String, dynamic>) {
      return body;
    }
    if (body is Map) {
      return Map<String, dynamic>.from(body);
    }
    throw const WordpressException(message: 'تعذر قراءة بيانات ووردبريس');
  }

  Future<Response<dynamic>> _get(
    String path, {
    Map<String, dynamic>? query,
    CancelToken? cancelToken,
  }) async {
    try {
      return await _dio.get<dynamic>(
        path,
        queryParameters: query,
        cancelToken: cancelToken,
      );
    } on DioException catch (error) {
      throw mapDioException(error);
    }
  }
}
