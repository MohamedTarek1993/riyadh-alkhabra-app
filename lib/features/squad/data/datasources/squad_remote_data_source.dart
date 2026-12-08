import '../../../../core/network/wordpress_api.dart';
import '../../domain/entities/club_member.dart';
import '../../domain/entities/member_group.dart';

class SquadRemoteDataSource {
  SquadRemoteDataSource(this._api);

  final WordpressApi _api;

  Future<List<MemberGroup>> fetchGroups() async {
    final List<dynamic> raw = await _api.getMembersTax();
    return raw
        .whereType<Map>()
        .map((item) => MemberGroup.fromJson(Map<String, dynamic>.from(item)))
        .where((group) => group.id != 0 && group.name.isNotEmpty)
        .toList();
  }

  Future<List<ClubMember>> fetchMembers({int? groupId, String? search}) async {
    final List<dynamic> raw = await _api.getMembers(
      perPage: 100,
      membersTaxId: groupId,
      search: search,
    );
    return raw
        .whereType<Map>()
        .map((item) => ClubMember.fromJson(Map<String, dynamic>.from(item)))
        .where((member) => member.id != 0 && member.name.isNotEmpty)
        .toList();
  }

  Future<ClubMember> fetchMember(int id) async {
    final Map<String, dynamic> raw = await _api.getMember(id);
    return ClubMember.fromJson(raw);
  }
}
