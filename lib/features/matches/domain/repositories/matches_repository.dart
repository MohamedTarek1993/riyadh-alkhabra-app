import 'package:dartz/dartz.dart';

import '../../../../core/network/failure.dart';
import '../../../home/domain/entities/club_event.dart';

abstract class MatchesRepository {
  Future<Either<Failure, List<ClubEvent>>> fetchEvents();

  Future<Either<Failure, ClubEvent>> fetchEvent(int id);
}
