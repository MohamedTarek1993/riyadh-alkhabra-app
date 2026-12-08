import 'package:dartz/dartz.dart';

import '../../../../core/network/failure.dart';
import '../entities/form_options.dart';

abstract interface class FormsRepository {
  Future<FormOptions> loadOptions({String lang = 'ar'});

  Future<Either<Failure, int>> submit({
    required String formType,
    required Map<String, String> fields,
    required String lang,
  });
}
