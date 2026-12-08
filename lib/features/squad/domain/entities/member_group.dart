import 'package:equatable/equatable.dart';

class MemberGroup extends Equatable {
  const MemberGroup({
    required this.id,
    required this.name,
    required this.count,
  });

  final int id;
  final String name;
  final int count;

  factory MemberGroup.fromJson(Map<String, dynamic> json) {
    return MemberGroup(
      id: json['id'] as int? ?? 0,
      name: json['name'] as String? ?? '',
      count: json['count'] as int? ?? 0,
    );
  }

  @override
  List<Object?> get props => [id, name, count];
}
