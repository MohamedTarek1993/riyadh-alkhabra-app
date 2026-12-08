import 'package:dartz/dartz.dart';

import '../../../../core/network/failure.dart';
import '../entities/club_profile.dart';

abstract class ClubInfoRepository {
  Future<Either<Failure, ClubProfile>> fetchClubProfile();
}
