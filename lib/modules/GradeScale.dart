import 'package:hive_ce/hive.dart';
import 'package:uuid/uuid.dart';
part '../repository/GradeScale.g.dart';
@HiveType(typeId: 2)
class GradeScale {
  @HiveField(0)
  String name;
  @HiveField(1)
  Map<String, double> scale;
  @HiveField(2)
  final String id;
  @HiveField(3)
  final String incompleteGrade;
  @HiveField(4)
  final String passOnlyGrade;
  GradeScale({String? id, required this.name, required this.scale, required this.incompleteGrade, required this.passOnlyGrade}) : id = id ?? Uuid().v4();
  @override
  bool operator ==(Object other) {
    return other is GradeScale && other.id == id;
  }
  @override
  int get hashCode => id.hashCode;
}

