import 'package:grade_calc/modules/GradeScale.dart';
import 'package:grade_calc/modules/Subject.dart';
import 'package:hive_ce/hive_ce.dart';
import 'package:uuid/uuid.dart';
part '../repository/Semester.g.dart';
@HiveType(typeId: 1)
class Semester {
  Semester({String? id, required this.name, this.subjects = const []}) : id = id ?? Uuid().v4();
  @HiveField(0)
  final String name;
  @HiveField(1)
  final String id; 
  @HiveField(2)
  final List<Subject> subjects;

  Semester copyWith({String? name, List<Subject>? subjects}) => Semester(id: id, name: name ?? this.name, subjects: subjects ?? this.subjects);
  int calcCreditHours({required String incompleteGrade, required String passOnlyGrade}){
    int total = 0;
    for(final subject in subjects){
      if(subject.creditHours == null || subject.grade == incompleteGrade || subject.grade == passOnlyGrade || subject.grade == null)continue;
      total += subject.creditHours!;
    }
    return total;
  }
  double calcPoints({required GradeScale scale}){
    double total = 0;
    for(final subject in subjects){
      if(subject.grade == null || subject.creditHours == null || subject.grade == scale.incompleteGrade || subject.grade == scale.passOnlyGrade)continue;
      total += subject.creditHours! * scale.scale[subject.grade]!;
    }
    return total;
  }
  List<Subject> get availableSubjects{
    List<Subject> s = [];

    for(final subject in subjects){
      if(subject.creditHours != null && subject.grade != null){
        s.add(subject);
      }
    }
    return s;
  }
  String calcGPA({required GradeScale scale}){
    double semseterGPA = calcCreditHours(incompleteGrade: scale.incompleteGrade, passOnlyGrade: scale.passOnlyGrade) == 0 ? 0 : calcPoints(scale: scale)/calcCreditHours(incompleteGrade: scale.incompleteGrade, passOnlyGrade: scale.passOnlyGrade);
    return semseterGPA.toStringAsFixed(2) ;
  }
}