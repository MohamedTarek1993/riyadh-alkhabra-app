import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/club_member.dart';
import '../../domain/entities/member_group.dart';
import '../../domain/repositories/squad_repository.dart';

sealed class SquadState extends Equatable {
  const SquadState();

  @override
  List<Object?> get props => [];
}

class SquadInitial extends SquadState {
  const SquadInitial();
}

class SquadLoading extends SquadState {
  const SquadLoading();
}

class SquadSuccess extends SquadState {
  const SquadSuccess({
    required this.members,
    required this.groups,
    this.selectedGroupId,
    this.searchQuery = '',
  });

  final List<ClubMember> members;
  final List<MemberGroup> groups;
  final int? selectedGroupId;
  final String searchQuery;

  @override
  List<Object?> get props => [members, groups, selectedGroupId, searchQuery];
}

class SquadError extends SquadState {
  const SquadError(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}

class SquadCubit extends Cubit<SquadState> {
  SquadCubit(this._repository) : super(const SquadInitial());

  final SquadRepository _repository;

  List<MemberGroup> _groups = const [];
  int? _selectedGroupId;
  String _searchQuery = '';

  Future<void> load() async {
    emit(const SquadLoading());

    final groupsResult = await _repository.fetchGroups();
    groupsResult.fold((_) => _groups = const [], (groups) => _groups = groups);

    await _fetchMembers();
  }

  Future<void> selectGroup(int? groupId) async {
    _selectedGroupId = groupId;
    emit(const SquadLoading());
    await _fetchMembers();
  }

  Future<void> search(String query) async {
    _searchQuery = query.trim();
    emit(const SquadLoading());
    await _fetchMembers();
  }

  Future<void> refresh() => _fetchMembers();

  Future<void> _fetchMembers() async {
    final result = await _repository.fetchMembers(
      groupId: _selectedGroupId,
      search: _searchQuery.isEmpty ? null : _searchQuery,
    );

    result.fold(
      (failure) => emit(SquadError(failure.message)),
      (members) => emit(
        SquadSuccess(
          members: members,
          groups: _groups,
          selectedGroupId: _selectedGroupId,
          searchQuery: _searchQuery,
        ),
      ),
    );
  }
}
