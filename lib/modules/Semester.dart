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
  int calcCreditHours(){
    int total = 0;
    for(final subject in subjects){
      if(subject.creditHours == null || subject.grade == 'I' || subject.grade == null)continue;
      total += subject.creditHours!;
    }
    return total;
  }
  double calcPoints({required Map<String, double> grades}){
    double total = 0;
    for(final subject in subjects){
      if(subject.grade == null || subject.creditHours == null || subject.grade == 'I')continue;
      total += subject.creditHours! * grades[subject.grade]!;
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
  String calcGPA({required Map<String, double> grades}){
    double semseterGPA = calcCreditHours() == 0 ? 0 : calcPoints(grades: grades)/calcCreditHours();
    return semseterGPA.toStringAsFixed(2) ;
  }
}