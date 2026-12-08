import 'package:dartz/dartz.dart';

import '../../../../core/network/error_mapper.dart';
import '../../../../core/network/failure.dart';
import '../../../home/domain/entities/club_event.dart';
import '../../domain/repositories/matches_repository.dart';
import '../datasources/matches_remote_data_source.dart';

class MatchesRepositoryImpl implements MatchesRepository {
  MatchesRepositoryImpl(this._remote);

  final MatchesRemoteDataSource _remote;

  @override
  Future<Either<Failure, List<ClubEvent>>> fetchEvents() async {
    try {
      return Right(await _remote.fetchEvents());
    } catch (error) {
      return Left(mapExceptionToFailure(error));
    }
  }

  @override
  Future<Either<Failure, ClubEvent>> fetchEvent(int id) async {
    try {
      return Right(await _remote.fetchEvent(id));
    } catch (error) {
      return Left(mapExceptionToFailure(error));
    }
  }
}
