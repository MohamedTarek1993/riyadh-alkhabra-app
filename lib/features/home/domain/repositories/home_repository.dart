import 'package:dartz/dartz.dart';

import '../../../../core/network/failure.dart';
import '../entities/home_feed.dart';

abstract class HomeRepository {
  Future<Either<Failure, HomeFeed>> fetchHomeFeed();
}
