import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/repositories/forms_repository.dart';

sealed class FormSubmitState extends Equatable {
  const FormSubmitState();

  @override
  List<Object?> get props => [];
}

class FormSubmitIdle extends FormSubmitState {
  const FormSubmitIdle();
}

class FormSubmitSending extends FormSubmitState {
  const FormSubmitSending();
}

class FormSubmitSuccess extends FormSubmitState {
  const FormSubmitSuccess(this.id);

  final int id;

  @override
  List<Object?> get props => [id];
}

class FormSubmitFailure extends FormSubmitState {
  const FormSubmitFailure(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}

class FormSubmitCubit extends Cubit<FormSubmitState> {
  FormSubmitCubit(this._repository) : super(const FormSubmitIdle());

  final FormsRepository _repository;

  Future<void> submit({
    required String formType,
    required Map<String, String> fields,
    required String lang,
  }) async {
    if (state is FormSubmitSending) {
      return;
    }
    emit(const FormSubmitSending());
    final result = await _repository.submit(
      formType: formType,
      fields: fields,
      lang: lang,
    );
    result.fold(
      (failure) => emit(FormSubmitFailure(failure.message)),
      (id) => emit(FormSubmitSuccess(id)),
    );
  }
}
