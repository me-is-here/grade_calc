import '../GradeScale.dart';

final List<GradeScale> defaultGradeScales = [
  GradeScale(name: "Default 1", incompleteGrade: "I", passOnlyGrade: "P", scale: {
    "A+" : 4,
    "A" : 3.7,
    "A-" : 3.4,
    "B+" : 3.2,
    "B" : 3,
    "B-" : 2.8,
    "C+" : 2.6,
    "C" : 2.4,
    "C-" : 2.2,
    "D+" : 2,
    "D" : 1.5,
    "D-" : 1,
    "F" : 0,
    "FF" : 0,
    "ABS" : 0,
    "I" : 0,
    "P" : 0,
  },),
  GradeScale(name: "Default 2", incompleteGrade: "I", passOnlyGrade: "P", scale: {
    "A+" : 4.0, // 97 - 100
    "A": 4.0, //93 - 96
    "A-" : 3.7, //89 - 92
    "B+" : 3.3, //84 - 88
    "B" : 3.0, //80 - 83
    "B-" : 2.7, //76 - 79
    "C+" : 2.3, //73 - 75
    "C" : 2.0, //70 - 72
    "C-" : 1.7, //67 - 69
    "D+" : 1.3, //64 - 66
    "D" : 1.0, // 60 - 63
    "F" : 0,
    "FF" : 0,
    "ABS" : 0,
    "I" : 0,
    "P" : 0,
  }),
  GradeScale(name: "Default 3", incompleteGrade: "I", passOnlyGrade: "P", scale: {
    "A+" : 4,
    "A": 4,
    "A-" : 4,
    "B+" : 4,
    "B" : 4,
    "B-" : 4,
    "C+" : 4,
    "C" : 4,
    "C-" : 4,
    "D+" : 4,
    "D" : 4,
    "D-" : 4,
    "F" : 4.3,
    "FF" : 4.6,
    "ABS" : 5,
    "I" : 0,
    "P" : 0,
  }),
];