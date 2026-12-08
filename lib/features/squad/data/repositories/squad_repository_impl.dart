import 'package:dartz/dartz.dart';

import '../../../../core/network/error_mapper.dart';
import '../../../../core/network/failure.dart';
import '../../domain/entities/club_member.dart';
import '../../domain/entities/member_group.dart';
import '../../domain/repositories/squad_repository.dart';
import '../datasources/squad_remote_data_source.dart';

class SquadRepositoryImpl implements SquadRepository {
  SquadRepositoryImpl(this._remote);

  final SquadRemoteDataSource _remote;

  @override
  Future<Either<Failure, List<MemberGroup>>> fetchGroups() async {
    try {
      return Right(await _remote.fetchGroups());
    } catch (error) {
      return Left(mapExceptionToFailure(error));
    }
  }

  @override
  Future<Either<Failure, List<ClubMember>>> fetchMembers({
    int? groupId,
    String? search,
  }) async {
    try {
      return Right(
        await _remote.fetchMembers(groupId: groupId, search: search),
      );
    } catch (error) {
      return Left(mapExceptionToFailure(error));
    }
  }

  @override
  Future<Either<Failure, ClubMember>> fetchMember(int id) async {
    try {
      return Right(await _remote.fetchMember(id));
    } catch (error) {
      return Left(mapExceptionToFailure(error));
    }
  }
}
