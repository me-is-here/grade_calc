import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:grade_calc/cubit/GradeCubit.dart';
import 'package:grade_calc/modules/constants/DefaultCreditHours.dart';

class Addmanysemestersdialog extends StatefulWidget {
  const Addmanysemestersdialog({super.key});

  @override
  State<Addmanysemestersdialog> createState() =>
      _AddmanysemestersdialogState();
}

class _AddmanysemestersdialogState extends State<Addmanysemestersdialog> {
  final TextEditingController semesterCount = TextEditingController();
  final TextEditingController subjectCount = TextEditingController();

  String? defaultGrade;
  int? defaultCredits;

  int step = 1;

  @override
  void dispose() {
    semesterCount.dispose();
    subjectCount.dispose();
    super.dispose();
  }

  void reset() {
    step = 1;
    semesterCount.clear();
    subjectCount.clear();
    defaultGrade = null;
    defaultCredits = null;
  }

  void openDialog(BuildContext context, GradeCubit cubit) {
    reset();

    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setDialog) {
            if (step == 1) {
              return buildSemesterDialog(context, setDialog);
            }

            return buildSubjectDialog(
              context,
              setDialog,
              cubit,
            );
          },
        );
      },
    );
  }

  AlertDialog buildSemesterDialog(
    BuildContext context,
    StateSetter setDialog,
  ) {
    
    return AlertDialog(
      
      title: const Text(
        "Add Multiple Semesters",
        style: TextStyle(
          fontWeight: FontWeight.bold,
        ),
      ),

      titlePadding: const EdgeInsets.fromLTRB(24, 20, 24, 5),

      contentPadding: const EdgeInsets.fromLTRB(24, 10, 24, 0),

      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "How many semesters would you like to add? (1-25)",
          ),

          const SizedBox(height: 15),

          TextField(
            controller: semesterCount,
            onChanged: (_) => setDialog(() {}),
            keyboardType: TextInputType.number,
            inputFormatters: [
              FilteringTextInputFormatter.digitsOnly,
              TextInputFormatter.withFunction(
                (oldVal, newVal){
                  if(newVal.text.isEmpty)return newVal;
                  int val = int.parse(newVal.text);
                  if(val >= 1 && val <= 25)return newVal;
                  return oldVal;
                }
              ),

              LengthLimitingTextInputFormatter(2),

            ],
            decoration: const InputDecoration(
              labelText: "Number of semesters",
              border: OutlineInputBorder(),
            ),
          ),
        ],
      ),

      actionsPadding: const EdgeInsets.fromLTRB(16, 5, 16, 10),

      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text("Cancel"),
        ),

        TextButton(
          onPressed: semesterCount.text.isEmpty
              ? null
              : () {
                  setDialog(() {
                    step = 2;
                  });
                },
          child: const Text("Next"),
        ),
      ],
    );
  }

  AlertDialog buildSubjectDialog(BuildContext context, StateSetter setDialog, GradeCubit cubit,) {
    final gradeScale = cubit.state.selectedGradeScale.scale;

    return AlertDialog(
      title: const Text(
        "Default Subject Settings",
        style: TextStyle(
          fontWeight: FontWeight.bold,
        ),
      ),

      titlePadding: const EdgeInsets.fromLTRB(24, 20, 24, 5),

      contentPadding: const EdgeInsets.fromLTRB(24, 10, 24, 0),

      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "You can optionally add subjects to each semester.",
          ),

          const SizedBox(height: 15),

          TextField(
            controller: subjectCount,
            onChanged: (_) => setDialog(() {}),
            keyboardType: TextInputType.number,
            inputFormatters: [
              FilteringTextInputFormatter.digitsOnly,
              TextInputFormatter.withFunction(
                (oldVal, newVal){
                  if(newVal.text.isEmpty)return newVal;
                  int val = int.parse(newVal.text);
                  if(val >= 1 && val <= 25)return newVal;
                  return oldVal;
                }
              )
            ],
            decoration: const InputDecoration(
              labelText: "Subjects per semester",
              border: OutlineInputBorder(),
            ),
          ),

          const SizedBox(height: 15),

          Row(
            children: [
              Expanded(
                child: DropdownMenu<String>(
                  expandedInsets: EdgeInsets.zero,
                  hintText: "Grade",
                  onSelected: (value) {
                    setDialog(() {
                      defaultGrade = value;
                    });
                  },
                  dropdownMenuEntries: gradeScale.keys
                      .map(
                        (grade) => DropdownMenuEntry<String>(
                          value: grade,
                          label: grade,
                        ),
                      )
                      .toList(),
                ),
              ),

              const SizedBox(width: 10),

              Expanded(
                child: DropdownMenu<int>(
                  expandedInsets: EdgeInsets.zero,
                  hintText: "Credits",
                  onSelected: (value) {
                    setDialog(() {
                      defaultCredits = value;
                    });
                  },
                  dropdownMenuEntries: DefaultCreditHours.values
                      .map(
                        (hours) => DropdownMenuEntry<int>(
                          value: hours,
                          label: hours.toString(),
                        ),
                      )
                      .toList(),
                ),
              ),
            ],
          ),
        ],
      ),

      actionsPadding: const EdgeInsets.fromLTRB(16, 5, 16, 10),

      actions: [
        TextButton(
          onPressed: () {
            setDialog(() {
              step = 1;
            });
          },
          child: const Text("Back"),
        ),

        TextButton(
          onPressed: subjectCount.text.isEmpty
              ? () {
                  cubit.addManySemesters(
                    numOfSemesters: int.parse(
                      semesterCount.text,
                    ),
                  );

                  Navigator.pop(context);
                }
              : (defaultGrade == null || defaultCredits == null)
                  ? null
                  : () {
                      cubit.addManySemesters(
                        numOfSemesters: int.parse(
                          semesterCount.text,
                        ),
                        numOfSubjects: int.parse(
                          subjectCount.text,
                        ),
                        creditHours: defaultCredits,
                        grade: defaultGrade,
                      );

                      Navigator.pop(context);
                    },
          child: const Text("Add"),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<GradeCubit>();

    return FloatingActionButton(
      onPressed: () => openDialog(context, cubit),
      mini: true,
      tooltip: "Add Many Semesters",
      heroTag: "Add Many Semester",
      child: const Icon(Icons.library_add),
    );
  }
}