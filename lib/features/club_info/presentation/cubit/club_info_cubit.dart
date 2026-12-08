import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/club_info_defaults.dart';
import '../../domain/entities/club_profile.dart';
import '../../domain/repositories/club_info_repository.dart';

sealed class ClubInfoState extends Equatable {
  const ClubInfoState();

  @override
  List<Object?> get props => [];
}

class ClubInfoInitial extends ClubInfoState {
  const ClubInfoInitial();
}

class ClubInfoLoading extends ClubInfoState {
  const ClubInfoLoading();
}

class ClubInfoSuccess extends ClubInfoState {
  const ClubInfoSuccess(this.profile);

  final ClubProfile profile;

  @override
  List<Object?> get props => [profile];
}

class ClubInfoCubit extends Cubit<ClubInfoState> {
  ClubInfoCubit(this._repository) : super(const ClubInfoInitial());

  final ClubInfoRepository _repository;

  Future<void> load() async {
    emit(const ClubInfoLoading());
    await _fetch();
  }

  Future<void> refresh() => _fetch();

  Future<void> _fetch() async {
    final result = await _repository.fetchClubProfile();
    result.fold(
      (failure) => emit(ClubInfoSuccess(ClubInfoDefaults.profile)),
      (profile) => emit(ClubInfoSuccess(profile)),
    );
  }
}
