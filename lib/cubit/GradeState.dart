import 'package:flutter/material.dart';
import 'package:grade_calc/modules/Semester.dart';
import 'package:grade_calc/modules/GradeScale.dart';



class GradeState {
  final List<Semester> semesters;
  final GradeScale selectedGradeScale;
  final ThemeMode theme;
  final bool privacyMode;
  const GradeState({
    required this.semesters,
    required this.selectedGradeScale,
    required this.theme,
    required this.privacyMode,
  });

  GradeState copyWith({
    List<Semester>? semesters,
    GradeScale? selectedGradeScale,
    ThemeMode? theme,
    bool? privacyMode,
  }) {
    return GradeState(
      semesters: semesters ?? this.semesters,
      selectedGradeScale: selectedGradeScale ?? this.selectedGradeScale,
      theme: theme ?? this.theme,
      privacyMode: privacyMode ?? this.privacyMode
    );
  }
}