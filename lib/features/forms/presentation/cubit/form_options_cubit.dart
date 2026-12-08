import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/form_options.dart';
import '../../domain/repositories/forms_repository.dart';

sealed class FormOptionsState extends Equatable {
  const FormOptionsState();

  @override
  List<Object?> get props => [];
}

class FormOptionsReady extends FormOptionsState {
  const FormOptionsReady(this.options);

  final FormOptions options;

  @override
  List<Object?> get props => [options];
}

class FormOptionsCubit extends Cubit<FormOptionsState> {
  FormOptionsCubit(this._repository, {required String lang})
    : _lang = lang == 'en' ? 'en' : 'ar',
      super(
        FormOptionsReady(FormOptions.fallback(lang == 'en' ? 'en' : 'ar')),
      );

  final FormsRepository _repository;
  final String _lang;

  Future<void> load() async {
    final FormOptions options = await _repository.loadOptions(lang: _lang);
    emit(FormOptionsReady(options));
  }
}
