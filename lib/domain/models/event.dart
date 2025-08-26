import 'package:hive/hive.dart';
import 'package:json_annotation/json_annotation.dart';

part 'event.g.dart';

@HiveType(typeId: 2)
@JsonSerializable()
class Event extends HiveObject {
  @HiveField(0)
  final String id;
  @HiveField(1)
  final String name;
  @HiveField(2)
  final DateTime date;
  @HiveField(3)
  final List<String> memberIds;
  @HiveField(4)
  final List<String> programIds;
  @HiveField(5)
  final Map<String, double> memberContributions;

  Event({
    required this.id,
    required this.name,
    required this.date,
    this.memberIds = const [],
    this.programIds = const [],
    this.memberContributions = const {},
  });

  factory Event.fromJson(Map<String, dynamic> json) => _$EventFromJson(json);
  Map<String, dynamic> toJson() => _$EventToJson(this);
}
