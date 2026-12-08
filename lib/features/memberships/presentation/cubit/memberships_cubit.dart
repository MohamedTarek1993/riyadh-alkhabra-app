import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../home/data/datasources/app_settings_loader.dart';
import '../../../home/data/parsers/app_settings_snapshot.dart';
import '../../../squad/domain/entities/club_member.dart';
import '../../../squad/domain/repositories/squad_repository.dart';
import '../../data/memberships_catalog.dart';

sealed class MembershipsState extends Equatable {
  const MembershipsState();

  @override
  List<Object?> get props => [];
}

class MembershipsInitial extends MembershipsState {
  const MembershipsInitial();
}

class MembershipsLoading extends MembershipsState {
  const MembershipsLoading();
}

class MembershipsSuccess extends MembershipsState {
  const MembershipsSuccess(this.members, this.packages);

  final List<ClubMember> members;
  final List<MembershipPackage> packages;

  @override
  List<Object?> get props => [members, packages];
}

class MembershipsError extends MembershipsState {
  const MembershipsError(this.message, {this.packages = const []});

  final String message;
  final List<MembershipPackage> packages;

  @override
  List<Object?> get props => [message, packages];
}

class MembershipsCubit extends Cubit<MembershipsState> {
  MembershipsCubit(this._repository, this._settings)
    : super(const MembershipsInitial());

  final SquadRepository _repository;
  final AppSettingsLoader _settings;

  Future<void> load() async {
    emit(const MembershipsLoading());
    final AppSettingsSnapshot settings = await _settings.load();
    final List<MembershipPackage> packages = settings.fromRemote
        ? settings.packages
        : MembershipsCatalog.packages;
    final result = await _repository.fetchMembers();
    result.fold(
      (failure) => emit(
        MembershipsError(failure.message, packages: packages),
      ),
      (members) => emit(MembershipsSuccess(members, packages)),
    );
  }
}
