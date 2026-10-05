import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:grade_calc/components/grades/SemesterCard.dart';
import 'package:grade_calc/components/grades/speedDial/SpeedDialButton.dart';
import 'package:grade_calc/components/utility/Drawer.dart';
import 'package:grade_calc/cubit/GradeCubit.dart';
import 'package:grade_calc/cubit/GradeState.dart';
import 'package:grade_calc/theme/AppColors.dart';

class Grades extends StatelessWidget {
  const Grades({super.key});
  
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GradeCubit, GradeState>(
      builder: (context, state) {
        final cubit = context.read<GradeCubit>();
        return Scaffold(
          drawer: MyDrawer(currentPage: AppPage.grades),
          appBar: AppBar(
            title: Text(
              "Enter You Grades",
            ),
          ),
          body:  Container(
            width: double.infinity,
            padding: EdgeInsets.all(10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Container(
                  padding: EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    border: Border.all(width: 2),
                    borderRadius: BorderRadius.circular(10),
                    color: Theme.of(context).brightness == Brightness.dark ? AppColors.darkGpa : AppColors.lightGpa
                  ),
                  child: Text(
                    "Total Credit hours: ${cubit.totalCreditHour}, CGPA: ${state.privacyMode ? state.privacyCover : (cubit.totalCreditHour == 0 ? 0 : cubit.cgpa.toStringAsFixed(2))}",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16
                    ),
                  ),
                ),
                Container(height: 10,),
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      children: List.generate(
                        state.semesters.length,
                        growable: true,
                        (index) {
                          final semester = state.semesters[index];
                          return Slidable(
                            key: ValueKey(semester.id),
                            enabled: !state.privacyMode,
                            endActionPane: ActionPane(
                              motion: DrawerMotion(),
                              children: [
                                SlidableAction(
                                  
                                  onPressed: (_) => cubit.removeSemester(index),
                                  backgroundColor: Colors.red,
                                  foregroundColor: Colors.white,
                                  label: "Delete",
                                  icon: Icons.delete,
                                ),
                              ]
                            ),
                            child: Semestercard(
                            key: ValueKey(semester.id),
                              semesterIndex: index,
                              scale: state.selectedGradeScale,
                              semester: state.semesters[index],
                            ),
                          );
                        }
                      ),
                    ),
                  ),
                ), 
              ],
            ),
          ),
          
          floatingActionButton: context.read<GradeCubit>().state.privacyMode ? SizedBox() : SpeedDialButton(),
        );
      },
    );
  }
}