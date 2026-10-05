// ignore_for_file: file_names

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_slidable/flutter_slidable.dart';

import 'package:grade_calc/components/grades/SubjectCard.dart';
import 'package:grade_calc/cubit/GradeCubit.dart';
import 'package:grade_calc/modules/GradeScale.dart';
import 'package:grade_calc/modules/Semester.dart';
import 'package:grade_calc/theme/AppColors.dart';

class Semestercard extends StatefulWidget {
  const Semestercard({
    super.key,
    required this.semesterIndex,
    required this.scale,
    required this.semester,
  });

  final GradeScale scale;
  final int semesterIndex;
  final Semester semester;

  @override
  State<Semestercard> createState() => _SemestercardState();
}

class _SemestercardState extends State<Semestercard> {
  late TextEditingController controller;

  @override
  void initState() {
    super.initState();
    controller = TextEditingController(
      text: widget.semester.name,
    );
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  void savecontroller() {
    final newName = controller.text.trim();
    if (newName == widget.semester.name) {return;}
    context.read<GradeCubit>().updateSemester(semesterIndex: widget.semesterIndex,name: newName,);
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<GradeCubit>();
    final semester = widget.semester;

    return Card(
      margin: EdgeInsets.all(5),
      child: Container(
        decoration: BoxDecoration(
          color: Theme.of(context).brightness == Brightness.dark ? AppColors.darkSemester : AppColors.lightSemester,
          border: Border.all(width: 2), 
          borderRadius: BorderRadius.circular(12)
        ),
        padding: EdgeInsets.symmetric(vertical: 0, horizontal: 7),
        child: ExpansionTile(
          enabled: !cubit.state.privacyMode,
          shape: const RoundedRectangleBorder(
            side: BorderSide.none,
          ),
          collapsedShape: const RoundedRectangleBorder(
            side: BorderSide.none,
          ),
          title: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(semester.name, textAlign: TextAlign.center, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),),
              IconButton(
                onPressed: () => cubit.state.privacyMode ? null : {
                  controller.text = semester.name,
                  showDialog(
                    context: context, 
                    builder: (context) => AlertDialog(
                      titlePadding: const EdgeInsets.fromLTRB(20, 15, 20, 5),
                      contentPadding: const EdgeInsets.fromLTRB(20, 5, 20, 0),
                      actionsPadding: const EdgeInsets.fromLTRB(10, 0, 10, 5),
                      title: Text("Edit Semester Name"),
                      content: TextField(controller: controller, onSubmitted: (_) {savecontroller(); Navigator.pop(context);},),
                      actions: [
                        TextButton(onPressed: () => Navigator.pop(context), child: Text("Cancel")),
                        TextButton(onPressed: () {savecontroller(); Navigator.pop(context);}, child: Text("Save"))
                      ],
                    ),
                  ),
                },
                icon: Icon(Icons.edit)
              )
            ],
          ),
          children: [
            ...List.generate(
              semester.subjects.length,
              (index) {
                final subject = semester.subjects[index];
                return Slidable(
                  key: ValueKey(subject.id),
                  endActionPane: ActionPane(
                    motion: const DrawerMotion(),
                    children: [
                      SlidableAction(
                        onPressed: (_) {
                          cubit.removeSubject(
                            semesterIndex: widget.semesterIndex,
                            subjectIndex: index,
                          );
                        },
                        backgroundColor: Colors.red,
                        foregroundColor: Colors.white,
                        label: "Delete",
                        icon: Icons.delete,
                      ),
                    ],
                  ),
                  child: Subjectcard(
                    key: ValueKey(subject.id),
                    subject: subject,
                    subjectIndex: index,
                    semesterIndex: widget.semesterIndex,
                  ),
                );
              },
            ),
            const SizedBox(height: 10),
            FloatingActionButton(
              onPressed: () =>cubit.addSubject(semesterIndex: widget.semesterIndex,),
              heroTag: "Add Subject ${semester.id}",
              child: const Icon(Icons.add),
            ),
            const SizedBox(height: 10),
            Text(
              "Total Credit Hours: ${semester.calcCreditHours(incompleteGrade: widget.scale.incompleteGrade, passOnlyGrade: widget.scale.passOnlyGrade)}, "
              "Semester GPA: ${semester.calcGPA(
                scale: widget.scale,
              )}",
            ),
            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }
}