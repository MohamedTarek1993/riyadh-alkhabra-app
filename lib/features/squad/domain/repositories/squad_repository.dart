import 'package:dartz/dartz.dart';

import '../../../../core/network/failure.dart';
import '../entities/club_member.dart';
import '../entities/member_group.dart';

abstract class SquadRepository {
  Future<Either<Failure, List<MemberGroup>>> fetchGroups();

  Future<Either<Failure, List<ClubMember>>> fetchMembers({
    int? groupId,
    String? search,
  });

  Future<Either<Failure, ClubMember>> fetchMember(int id);
}
