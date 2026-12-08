import 'package:dio/dio.dart';

class WordpressException implements Exception {
  const WordpressException({
    required this.message,
    this.statusCode,
    this.cause,
  });

  final String message;
  final int? statusCode;
  final Object? cause;

  @override
  String toString() => 'WordpressException($statusCode): $message';
}

WordpressException mapDioException(DioException error) {
  switch (error.type) {
    case DioExceptionType.connectionTimeout:
    case DioExceptionType.sendTimeout:
    case DioExceptionType.receiveTimeout:
    case DioExceptionType.connectionError:
      return WordpressException(message: 'تعذر الاتصال بالشبكة', cause: error);
    case DioExceptionType.badResponse:
      final int? code = error.response?.statusCode;
      return WordpressException(
        message: _messageForStatus(code, error.response?.data),
        statusCode: code,
        cause: error,
      );
    case DioExceptionType.cancel:
      return WordpressException(message: 'تم إلغاء الطلب', cause: error);
    case DioExceptionType.badCertificate:
      return WordpressException(
        message: 'شهادة الاتصال غير موثوقة',
        cause: error,
      );
    case DioExceptionType.unknown:
    case DioExceptionType.transformTimeout:
      return WordpressException(message: 'حدث خطأ غير متوقع', cause: error);
  }
}

String _messageForStatus(int? code, Object? data) {
  final String? wpMessage = _wordpressMessage(data);
  if (wpMessage != null && wpMessage.isNotEmpty) {
    return wpMessage;
  }
  return switch (code) {
    400 => 'طلب غير صالح',
    401 || 403 => 'غير مصرح بالوصول',
    404 => 'المحتوى غير موجود',
    429 => 'طلبات كثيرة، حاول لاحقاً',
    _ => 'حدث خطأ في الخادم',
  };
}

String? _wordpressMessage(Object? data) {
  if (data is Map<String, dynamic>) {
    final Object? message = data['message'];
    if (message is String) {
      return message.replaceAll(RegExp(r'<[^>]*>'), '');
    }
  }
  return null;
}
