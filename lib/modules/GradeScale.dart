import 'package:hive_ce/hive.dart';
part '../repository/GradeScale.g.dart';
@HiveType(typeId: 2)
class GradeScale {
  @HiveField(0)
  String name;
  @HiveField(1)
  Map<String, double> scale;
  GradeScale({required this.name, required this.scale});
}
