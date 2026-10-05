import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:grade_calc/cubit/GradeState.dart';
import 'package:grade_calc/modules/constants/DefaultCreditHours.dart';
import 'package:grade_calc/modules/constants/DefaultGrades.dart';
import 'package:grade_calc/modules/GradeScale.dart';
import 'package:grade_calc/modules/Semester.dart';
import 'package:grade_calc/modules/Subject.dart';
import 'package:grade_calc/repository/gradeRepository.dart';

class GradeCubit extends Cubit<GradeState> {
  final Graderepository repository;

  GradeCubit(this.repository) : super(GradeState(semesters: repository.loadSemesters(), selectedGradeScale: repository.loadGradeScale() ?? defaultGradeScales.first, theme: ThemeMode.light, privacyMode: repository.loadPrivacyMode(), customScales: repository.loadCusomScales(), privacyCover: repository.loadPrivacyCover()),);

  void addSemester({String? name, }) {
    final semesters = List<Semester>.from(state.semesters);
    semesters.add(Semester(name: name ?? "Semester ${semesters.length + 1}",),);
    emit(state.copyWith(semesters: semesters,),);
    repository.saveSemesters(semesters);
  }

  void addManySemesters({required int numOfSemesters, int? numOfSubjects, String? name, String? grade, int? creditHours,}) {
    final semesters = List<Semester>.from(state.semesters);
    for (int i = 0; i < numOfSemesters; i++) {
      final subjects = <Subject>[];
      for (int j = 0; j < (numOfSubjects ?? 0); j++) {
        subjects.add(
          Subject(name: name ?? "Subject ${j + 1}", grade: grade, creditHours: creditHours,),
        );
      }
      semesters.add(
        Semester(name: name ?? "Semester ${semesters.length + 1}", subjects: subjects,),
      );
    }
    emit(state.copyWith(semesters: semesters));
    repository.saveSemesters(semesters);
  }

  void removeSemester(int index) {
    final semesters = List<Semester>.from(state.semesters);
    semesters.removeAt(index);
    emit(state.copyWith(semesters: semesters,),);
    repository.saveSemesters(semesters);
  }

  void updateGradeScale(GradeScale scale){
    clearGrades();
    emit(state.copyWith(selectedGradeScale: scale));
    repository.saveGradeScale(scale);
  }

  void addNewScale(GradeScale scale){
    final scales = List<GradeScale>.from(state.customScales);
    scales.add(scale);
    emit(state.copyWith(customScales: scales));
    updateGradeScale(scale);
    repository.saveCustomScales(scales);
  }

  void removeGradeScale(GradeScale scale){
    final scales = List<GradeScale>.from(state.customScales);
    scales.remove(scale);
    emit(state.copyWith(customScales: scales));
    repository.saveCustomScales(scales);
  }

  int get totalCreditHour {
    int total = 0;
    for (final semester in state.semesters) {
      total += semester.calcCreditHours(incompleteGrade: state.selectedGradeScale.incompleteGrade, passOnlyGrade: state.selectedGradeScale.passOnlyGrade);}
    return total;
  }

  double get totalPoints {
    double total = 0;
    for (final semester in state.semesters) {
      total += semester.calcPoints(scale: state.selectedGradeScale,);
    }
    return total;
  }

  double get cgpa {
    if (totalCreditHour == 0) {return 0;}
    return totalPoints / totalCreditHour;
  }

  int get totalSubjects{
    int total = 0;
    for(final semester in state.semesters){
      for(final subject in semester.subjects){
        total += subject.creditHours == null || subject.grade == state.selectedGradeScale.incompleteGrade || subject.grade == null ? 0 : 1;
      }
    }
    return total;
  }

  List<Semester> get totalSemesters{
    List<Semester> total = [];
    for(final semester in state.semesters){
      for(final subject in semester.subjects){
        if(subject.creditHours != null && subject.grade != state.selectedGradeScale.incompleteGrade && subject.grade != null){
          total.add(semester);
          break;
        }
      }
    }
    return total;
  }
  List<Semester> get totalSemestersWithIncomplete{
    List<Semester> total = [];
    for(final semester in state.semesters){
      for(final subject in semester.subjects){
        if(subject.creditHours != null && subject.grade != null && subject.creditHours != 0){
          total.add(semester);
          break;
        }
      }
    }
    return total;
  }

  void addSubject({required int semesterIndex, String? name, String? grade, int? creditHours}) {
    final semesters = List<Semester>.from(state.semesters);
    final semester = semesters[semesterIndex];
    final subjects = List<Subject>.from(semester.subjects,);
    subjects.add(Subject(name: name ?? "Subject ${subjects.length + 1}", grade: grade, creditHours: creditHours),);
    final updatedSemester = semester.copyWith(subjects: subjects,);
    semesters[semesterIndex] = updatedSemester;
    emit(state.copyWith(semesters: semesters,),);
    repository.saveSemesters(semesters);
  }

  void removeSubject({required int semesterIndex, required int subjectIndex,}) {
    final semesters = List<Semester>.from(state.semesters);
    final semester = semesters[semesterIndex];
    final subjects = List<Subject>.from(semester.subjects,);
    subjects.removeAt(subjectIndex);
    final updatedSemester = semester.copyWith(subjects: subjects,);
    semesters[semesterIndex] = updatedSemester;
    emit(state.copyWith(semesters: semesters,),);
    repository.saveSemesters(semesters);
  }
  
  void updateSubject({required String name, required int? creditHours, required String? grade, required int subjectIndex, required int semesterIndex,}) {
    final semesters = List<Semester>.from(state.semesters);
    final semester = semesters[semesterIndex];
    final subjects = List<Subject>.from(semester.subjects,);
    final updatedSubject = subjects[subjectIndex].copyWith(name: name, creditHours: creditHours, grade: grade);
    subjects[subjectIndex] = updatedSubject;
    final updatedSemester = semester.copyWith(subjects: subjects,);
    semesters[semesterIndex] = updatedSemester;
    emit(state.copyWith(semesters: semesters,),);
    repository.saveSemesters(semesters);
  }

  void updateSemester({required int semesterIndex, String? name, List<Subject>? subjects}){
    final semesters = List<Semester>.from(state.semesters);
    semesters[semesterIndex] = semesters[semesterIndex].copyWith(name: name, subjects: subjects,);
    emit(state.copyWith(semesters: semesters));
    repository.saveSemesters(semesters);
  }

  Map<String, List<Subject>> distributionGrades({required List<Semester> semesters, required Map<String, double> scale}){
    Map<String, List<Subject>> res = {
      for(final grade in scale.keys) grade: []
    };
    for(final semester in semesters){
      for(final subject in semester.subjects){
        if(subject.grade == null || subject.creditHours == null)continue;
        res[subject.grade]!.add(subject);
      }
    }
    return res;
  }

  Map<String, List<Subject>> distributionHours({required List<Semester> semesters}){
    Map<String, List<Subject>> res = {
      for(int i in DefaultCreditHours.values)i.toString() : []
    };
    for(final semester in semesters){
      for(final subject in semester.subjects){
        if(subject.creditHours == null || subject.grade == null)continue;
        res[subject.creditHours.toString()]!.add(subject);
      }
    }
    return res;
  }

  void deleteXSemesters({required int numberOfSemesters}){
    if(numberOfSemesters >= state.semesters.length){clearState(); return;}
    final int start = state.semesters.length - numberOfSemesters;
    final List<Semester> semesters = List.from(state.semesters);
    semesters.removeRange(start, semesters.length);
    emit(state.copyWith(semesters: semesters));
    repository.saveSemesters(semesters);
  }
  
  double calculateWhatIf({required Map<String, String> hypotheticalGrades,}) {
    double points = 0;
    int creditHours = 0;
    for (final semester in state.semesters) {
      for (final subject in semester.subjects) {
        if (subject.creditHours == null) continue;
        final grade = hypotheticalGrades[subject.id] ?? (state.privacyMode ? state.selectedGradeScale.incompleteGrade : subject.grade);
        if (grade == null || grade == state.selectedGradeScale.incompleteGrade) continue;
        points += subject.creditHours! * state.selectedGradeScale.scale[grade]!;
        creditHours += subject.creditHours!;
      }
    }
    if (creditHours == 0) return 0;
    return points / creditHours;
  }

  Map<String, Semester> inCompleteInfo(){
    final Map<String, Semester> res = {};
    for(final semester in state.semesters){
      if(semester.subjects.isEmpty)res[semester.id] = Semester(name: semester.name, id: semester.id, subjects: []);
      for(final subject in semester.subjects){
        if(subject.grade == null || subject.creditHours == null){
          res.putIfAbsent(semester.id, () => Semester(name: semester.name, id: semester.id, subjects: []));
          res[semester.id]!.subjects.add(subject);
        }
      }
    }
    return res;
  }

  void togglePrivacyMode(){
    emit(state.copyWith(privacyMode: !state.privacyMode));
    repository.savePrivacyMode(state.privacyMode);
  }

  void savePrivacyCover(String privacyCover){
    emit(state.copyWith(privacyCover: privacyCover));
    repository.savePrivacyCover(privacyCover);
  }

  void clearGrades(){
    final semesters = state.semesters.map(
      (semester){
        return semester.copyWith(
          subjects: semester.subjects.map(
            (subject){
              return subject.copyWithNull(creditHours: subject.creditHours);
            }
          ).toList()
        );
      }
    ).toList();
    emit(state.copyWith(semesters: semesters));
    repository.saveSemesters(semesters);
  }

  void clearCreaditHours(){
    final semesters = state.semesters.map(
      (semester) => semester.copyWith(
        subjects: semester.subjects.map(
          (subject) => subject.copyWithNull(grade: subject.grade)
        ).toList()
      )
    ).toList();
    emit(state.copyWith(semesters: semesters));
    repository.saveSemesters(semesters);
  }

  Future<void> clearState() async{
    await repository.clearState();
    emit(GradeState(semesters: [], selectedGradeScale: defaultGradeScales.first, theme: ThemeMode.light, privacyMode: false, customScales: [], privacyCover: "***"));
  }
}