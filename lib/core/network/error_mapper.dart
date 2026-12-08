import 'failure.dart';
import 'wordpress_exception.dart';

Failure mapExceptionToFailure(Object error) {
  if (error is Failure) {
    return error;
  }
  if (error is WordpressException) {
    final int? code = error.statusCode;
    if (code == 401 || code == 403) {
      return UnauthorizedFailure(error.message);
    }
    if (code == 404) {
      return NotFoundFailure(error.message);
    }
    if (code == null) {
      return NetworkFailure(error.message);
    }
    return ServerFailure(error.message);
  }
  return const ServerFailure();
}
