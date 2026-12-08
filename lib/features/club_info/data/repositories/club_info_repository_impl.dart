import 'package:dartz/dartz.dart';

import '../../../../core/network/error_mapper.dart';
import '../../../../core/network/failure.dart';
import '../../domain/entities/club_profile.dart';
import '../../domain/repositories/club_info_repository.dart';
import '../datasources/club_info_remote_data_source.dart';

class ClubInfoRepositoryImpl implements ClubInfoRepository {
  ClubInfoRepositoryImpl(this._remote);

  final ClubInfoRemoteDataSource _remote;

  @override
  Future<Either<Failure, ClubProfile>> fetchClubProfile() async {
    try {
      return Right(await _remote.fetchClubProfile());
    } catch (error) {
      return Left(mapExceptionToFailure(error));
    }
  }
}
