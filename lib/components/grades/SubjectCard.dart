// ignore_for_file: file_names

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grade_calc/modules/Subject.dart';
import 'package:grade_calc/cubit/GradeCubit.dart';
import 'package:grade_calc/modules/constants/DefaultCreditHours.dart';
import 'package:grade_calc/theme/AppColors.dart';

class Subjectcard extends StatefulWidget {
  const Subjectcard({
    super.key,
    required this.subject,
    required this.subjectIndex,
    required this.semesterIndex,
  });

  final int subjectIndex;
  final int semesterIndex;
  final Subject subject;

  @override
  State<Subjectcard> createState() => _SubjectcardState();
}

class _SubjectcardState extends State<Subjectcard> {
  late TextEditingController controller;

  
  void saveName() {
    final newName = controller.text.trim();

    if (newName.isEmpty || newName == widget.subject.name) {
      return;
    }

    context.read<GradeCubit>().updateSubject(
      name: newName,
      creditHours: widget.subject.creditHours,
      grade: widget.subject.grade,
      subjectIndex: widget.subjectIndex,
      semesterIndex: widget.semesterIndex,
    );
  }
  @override
  void initState() {
    super.initState();

    controller = TextEditingController(
      text: widget.subject.name,
    );
  }

  void updateSubject({
    String? name,
    int? creditHours,
    String? grade,
  }) {
    context.read<GradeCubit>().updateSubject(
      name: name ?? controller.text,
      creditHours: creditHours ?? widget.subject.creditHours,
      grade: grade ?? widget.subject.grade,
      subjectIndex: widget.subjectIndex,
      semesterIndex: widget.semesterIndex,
    );
  }


  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    final gradePoints = context.read<GradeCubit>().state.selectedGradeScale.scale;

    return Container(
      padding: const EdgeInsets.fromLTRB(10, 0, 10, 10),
      margin: const EdgeInsets.all(5),
      decoration: BoxDecoration(
        color: Theme.of(context).brightness == Brightness.dark ? AppColors.darkSubject : AppColors.lightSubject,
        border: Border.all(width: 1.5),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        children: [
          
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(widget.subject.name, style: TextStyle(fontWeight: FontWeight.w600),),
              IconButton(
                onPressed: () {
                  controller.text = widget.subject.name;
                  showDialog(
                    context: context,
                    builder: (context) => AlertDialog(
                      titlePadding: const EdgeInsets.fromLTRB(20, 15, 20, 5),
                      contentPadding: const EdgeInsets.fromLTRB(20, 5, 20, 0),
                      actionsPadding: const EdgeInsets.fromLTRB(10, 0, 10, 5),

                      title: const Text("Edit Subject Name"),

                      content: TextField(
                        controller: controller,
                        autofocus: true,
                        onSubmitted: (_) {
                          saveName();
                          Navigator.pop(context);
                        },
                      ),

                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: const Text("Cancel"),
                        ),
                        TextButton(
                          onPressed: () {
                            saveName();
                            Navigator.pop(context);
                          },
                          child: const Text("Save"),
                        ),
                      ],
                    ),
                  );
                },
                icon: const Icon(Icons.edit, ),
              )
            ],
          ),

          const SizedBox(height: 10),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const SizedBox(width: 20),

              DropdownMenu<String>(
                initialSelection: widget.subject.grade,
                hintText: "Choose your grade",
                width: 145,
                menuHeight: 150,

                dropdownMenuEntries: gradePoints.keys
                    .map(
                      (grade) => DropdownMenuEntry<String>(
                        value: grade,
                        label: grade,
                      ),
                    )
                    .toList(),

                onSelected: (grade) {
                  if (grade == null) return;

                  updateSubject(
                    grade: grade,
                  );
                },
              ),

              DropdownMenu<int>(
                initialSelection: widget.subject.creditHours,
                hintText: "Credit Hours",
                width: 145,
                menuHeight: 150,

                onSelected: (creditHours) {
                  if (creditHours == null) return;

                  updateSubject(
                    creditHours: creditHours,
                  );
                },

                dropdownMenuEntries: [
                  ...DefaultCreditHours.values.map(
                    (hour) => DropdownMenuEntry(value: hour, label: hour.toString())
                  )
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}