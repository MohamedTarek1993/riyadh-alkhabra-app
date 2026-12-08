import 'package:dartz/dartz.dart';

import '../../../../core/network/error_mapper.dart';
import '../../../../core/network/failure.dart';
import '../../domain/entities/form_options.dart';
import '../../domain/repositories/forms_repository.dart';
import '../datasources/forms_remote_data_source.dart';

class FormsRepositoryImpl implements FormsRepository {
  FormsRepositoryImpl(this._remote);

  final FormsRemoteDataSource _remote;
  final Map<String, FormOptions> _cache = {};

  @override
  Future<FormOptions> loadOptions({String lang = 'ar'}) async {
    final String code = lang == 'en' ? 'en' : 'ar';
    final FormOptions? cached = _cache[code];
    if (cached != null) {
      return cached;
    }
    try {
      final FormOptions options = await _remote.fetchOptions(lang: code);
      _cache[code] = options;
      return options;
    } catch (_) {
      return FormOptions.fallback(code);
    }
  }

  @override
  Future<Either<Failure, int>> submit({
    required String formType,
    required Map<String, String> fields,
    required String lang,
  }) async {
    try {
      final int id = await _remote.submit(
        formType: formType,
        fields: fields,
        lang: lang == 'en' ? 'en' : 'ar',
      );
      return Right(id);
    } catch (error) {
      return Left(mapExceptionToFailure(error));
    }
  }
}
