import 'package:hive/hive.dart';
import 'package:json_annotation/json_annotation.dart';

part 'member.g.dart';

@HiveType(typeId: 0)
@JsonSerializable()
class Member extends HiveObject {
  @HiveField(0)
  final String id;
  @HiveField(1)
  final String name;
  @HiveField(2)
  final String phoneNumber;
  @HiveField(3)
  final double totalContribution; // To track contributions across all events

  Member({
    required this.id,
    required this.name,
    required this.phoneNumber,
    this.totalContribution = 0.0,
  });

  factory Member.fromJson(Map<String, dynamic> json) => _$MemberFromJson(json);
  Map<String, dynamic> toJson() => _$MemberToJson(this);
}
