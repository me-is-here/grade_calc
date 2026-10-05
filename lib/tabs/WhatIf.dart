import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grade_calc/cubit/GradeCubit.dart';
import 'package:grade_calc/theme/AppColors.dart';

class WhatIf extends StatefulWidget {
  const WhatIf({super.key});

  @override
  State<WhatIf> createState() => _WhatIfState();
}
class _WhatIfState extends State<WhatIf> {
  final Map<String, String> hypotheticalGrades = {};
  @override
  Widget build(BuildContext context) {
    final cubit = context.read<GradeCubit>();
    final state = context.watch<GradeCubit>().state;
    final currentCGPA = context.read<GradeCubit>().state.privacyMode ? 0 : cubit.cgpa;
    final whatIfCGPA = cubit.calculateWhatIf(hypotheticalGrades: hypotheticalGrades,);
    final totalSemestersWithIncomplete = cubit.totalSemestersWithIncomplete;
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              margin: const EdgeInsets.all(10),
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Theme.of(context).brightness == Brightness.dark ? AppColors.darkGpa : AppColors.lightGpa,
                border: Border.all(width: 2),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                children: [
                  const Text(
                    "Expected CGPA",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    whatIfCGPA.toStringAsFixed(2),
                    style: const TextStyle(
                      fontSize: 35,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text("Change: ${ state.privacyMode ? "What? you expecting something here?" : ((whatIfCGPA - currentCGPA > 0 ? "+" : "") + (whatIfCGPA - currentCGPA).toStringAsFixed(2))}",),
                  TextButton.icon(
                    onPressed: hypotheticalGrades.isEmpty ? null : () {setState(() {hypotheticalGrades.clear();});},
                    icon: const Icon(Icons.refresh),
                    label: const Text("Reset", style: TextStyle(fontSize: 16),),
                  ),
                ],
              ),
            ),
            if(totalSemestersWithIncomplete.isEmpty) Text(
              "There is nothing to see here yet! \ncome back when you fill atleast one subject",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
            ...totalSemestersWithIncomplete.map(
              (semester) {
                return Card(
                  margin: EdgeInsets.all(7.5),
                  child: Container(
                    decoration: BoxDecoration(
                      border: Border.all(width: 2), borderRadius: BorderRadius.circular(12)
                    ),
                    child: ExpansionTile(
                      shape: BeveledRectangleBorder(
                        side: BorderSide.none
                      ),
                      title: Text(semester.name),
                      children: [
                        ...semester.subjects.map(
                          (subject) {
                            if (subject.grade == null || subject.creditHours == null || subject.grade == 'P' || subject.creditHours == 0) {return const SizedBox();}
                            final selectedGrade = hypotheticalGrades[subject.id] ?? (context.read<GradeCubit>().state.privacyMode ? state.selectedGradeScale.incompleteGrade : subject.grade);
                            return ListTile(
                              title: Text(subject.name),
                              subtitle: Text("Current: ${context.read<GradeCubit>().state.privacyMode ? state.privacyCover : subject.grade}",),
                              trailing: DropdownButton<String>(
                                menuMaxHeight: 150,
                                value: selectedGrade,
                                items: state.selectedGradeScale.scale.keys.map((grade) => DropdownMenuItem(
                                    value: grade,
                                    child: Text(grade),
                                  ),
                                ).toList(),
                                onChanged: (grade) {
                                  if (grade == null) return;
                                  setState(() {hypotheticalGrades[subject.id] = grade;});
                                },
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}