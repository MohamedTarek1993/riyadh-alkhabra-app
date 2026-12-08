import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/club_member.dart';
import '../../domain/repositories/squad_repository.dart';

sealed class SquadDetailState extends Equatable {
  const SquadDetailState();

  @override
  List<Object?> get props => [];
}

class SquadDetailInitial extends SquadDetailState {
  const SquadDetailInitial();
}

class SquadDetailLoading extends SquadDetailState {
  const SquadDetailLoading();
}

class SquadDetailSuccess extends SquadDetailState {
  const SquadDetailSuccess(this.member);

  final ClubMember member;

  @override
  List<Object?> get props => [member];
}

class SquadDetailError extends SquadDetailState {
  const SquadDetailError(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}

class SquadDetailCubit extends Cubit<SquadDetailState> {
  SquadDetailCubit(this._repository) : super(const SquadDetailInitial());

  final SquadRepository _repository;

  Future<void> load(int id) async {
    emit(const SquadDetailLoading());
    final result = await _repository.fetchMember(id);
    result.fold(
      (failure) => emit(SquadDetailError(failure.message)),
      (member) => emit(SquadDetailSuccess(member)),
    );
  }
}
