import 'package:dio/dio.dart';

import '../constants/api_endpoints.dart';
import 'header_interceptor.dart';
import 'logging_interceptor.dart';

Dio createDioClient() {
  final Dio dio = Dio(
    BaseOptions(
      baseUrl: ApiEndpoints.baseUrl,
      connectTimeout: const Duration(seconds: 20),
      receiveTimeout: const Duration(seconds: 20),
      sendTimeout: const Duration(seconds: 20),
      responseType: ResponseType.json,
      listFormat: ListFormat.multi,
    ),
  );

  dio.interceptors.addAll([HeaderInterceptor(), LoggingInterceptor()]);

  return dio;
}
