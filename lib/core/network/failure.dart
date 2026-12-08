import 'package:equatable/equatable.dart';

sealed class Failure extends Equatable {
  const Failure(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}

class ServerFailure extends Failure {
  const ServerFailure([super.message = 'حدث خطأ في الخادم']);
}

class NetworkFailure extends Failure {
  const NetworkFailure([super.message = 'تعذر الاتصال بالشبكة']);
}

class CacheFailure extends Failure {
  const CacheFailure([super.message = 'تعذر قراءة البيانات المحفوظة']);
}

class ParsingFailure extends Failure {
  const ParsingFailure([super.message = 'تعذر قراءة بيانات ووردبريس']);
}

class UnauthorizedFailure extends Failure {
  const UnauthorizedFailure([super.message = 'انتهت صلاحية الجلسة']);
}

class NotFoundFailure extends Failure {
  const NotFoundFailure([super.message = 'المحتوى غير موجود']);
}
