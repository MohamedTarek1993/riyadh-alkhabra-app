import 'package:dio/dio.dart';

class HeaderInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    options.headers[Headers.acceptHeader] = 'application/json';
    final bool isMultipart = options.data is FormData;
    if (!isMultipart && options.method.toUpperCase() != 'GET') {
      options.headers[Headers.contentTypeHeader] = 'application/json';
    } else {
      options.headers.remove(Headers.contentTypeHeader);
    }
    handler.next(options);
  }
}
