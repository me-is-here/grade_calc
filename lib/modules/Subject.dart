// ignore_for_file: file_names
import 'package:hive_ce/hive.dart';
import 'package:uuid/uuid.dart';

part '../repository/Subject.g.dart';
@HiveType(typeId: 0)
class Subject {
  @HiveField(0)
  final String name;
  @HiveField(1)
  final int? creditHours;
  @HiveField(2)
  final String? grade;
  @HiveField(3)
  final String id;
  Subject({String? id, required this.name, this.creditHours, this.grade}) : id = id ?? const Uuid().v4();
  Subject copyWith({String? name, int? creditHours, String? grade,}) => Subject(id: id, name: name ?? this.name, creditHours: creditHours ?? this.creditHours, grade: grade ?? this.grade,);
  Subject copyWithNull({String? name, int? creditHours, String? grade,}) => Subject(id: id, name: name ?? this.name, creditHours: creditHours, grade: grade,);
}