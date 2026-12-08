import 'package:dartz/dartz.dart';

import '../../../../core/network/error_mapper.dart';
import '../../../../core/network/failure.dart';
import '../../domain/entities/home_feed.dart';
import '../../domain/repositories/home_repository.dart';
import '../datasources/home_remote_data_source.dart';

class HomeRepositoryImpl implements HomeRepository {
  HomeRepositoryImpl(this._remote);

  final HomeRemoteDataSource _remote;

  @override
  Future<Either<Failure, HomeFeed>> fetchHomeFeed() async {
    try {
      final HomeFeed feed = await _remote.fetchHomeFeed();
      return Right(feed);
    } catch (error) {
      return Left(mapExceptionToFailure(error));
    }
  }
}
