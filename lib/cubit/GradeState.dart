import 'package:flutter/material.dart';
import 'package:grade_calc/modules/Semester.dart';
import 'package:grade_calc/modules/GradeScale.dart';



class GradeState {
  final List<Semester> semesters;
  final GradeScale selectedGradeScale;
  final ThemeMode theme;
  final bool privacyMode;
  final List<GradeScale> customScales;
  final String privacyCover;
  const GradeState({
    required this.semesters,
    required this.selectedGradeScale,
    required this.theme,
    required this.privacyMode,
    required this.customScales,
    required this.privacyCover,
  });

  GradeState copyWith({
    List<Semester>? semesters,
    GradeScale? selectedGradeScale,
    ThemeMode? theme,
    bool? privacyMode,
    List<GradeScale>? customScales,
    String? privacyCover,
  }) {
    return GradeState(
      semesters: semesters ?? this.semesters,
      selectedGradeScale: selectedGradeScale ?? this.selectedGradeScale,
      theme: theme ?? this.theme,
      privacyMode: privacyMode ?? this.privacyMode,
      customScales: customScales ?? this.customScales,
      privacyCover: privacyCover ?? this.privacyCover,
    );
  }
}