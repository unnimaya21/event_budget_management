import 'package:hive/hive.dart';
import 'package:json_annotation/json_annotation.dart';

part 'program.g.dart';

@HiveType(typeId: 1)
@JsonSerializable()
class Program extends HiveObject {
  @HiveField(0)
  final String id;
  @HiveField(1)
  final String name;
  @HiveField(2)
  final double estimatedBudget;
  @HiveField(3)
  final double actualBudget;
  @HiveField(4)
  final bool isFinished;

  Program({
    required this.id,
    required this.name,
    required this.estimatedBudget,
    this.actualBudget = 0.0,
    this.isFinished = false,
  });

  factory Program.fromJson(Map<String, dynamic> json) =>
      _$ProgramFromJson(json);
  Map<String, dynamic> toJson() => _$ProgramToJson(this);
}
