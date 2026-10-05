import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grade_calc/components/utility/Drawer.dart';
import 'package:grade_calc/components/dashboard/GradeDistribution.dart';
import 'package:grade_calc/components/dashboard/HoursDistribution.dart';
import 'package:grade_calc/components/dashboard/InCompleteInfo.dart';
import 'package:grade_calc/components/dashboard/Overview.dart';
import 'package:grade_calc/components/dashboard/SemestersData.dart';
import 'package:grade_calc/cubit/GradeCubit.dart';
import 'package:grade_calc/cubit/GradeState.dart';

class Dashboard extends StatelessWidget {
  const Dashboard({super.key,});
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GradeCubit, GradeState>(
      builder: (context, state) {
        final cubit = context.read<GradeCubit>();
        final distributionGrades = cubit.distributionGrades(semesters: state.semesters, scale: state.selectedGradeScale.scale);
        final distributionHours = cubit.distributionHours(semesters: state.semesters);
        final totalSemesters = cubit.totalSemesters;
        return Scaffold(
          appBar: AppBar(
            title: Text("Statistics"),
          ),
          drawer: MyDrawer(currentPage: AppPage.dashboard,),
          body: SingleChildScrollView(
            child: Column(
              children: [
                Overview(totalSemesters: totalSemesters, cgpa: cubit.cgpa, totalCreditHour: cubit.totalCreditHour, totalSubjects: cubit.totalSubjects,),
                Semestersdata(totalSemesters: totalSemesters, scale: state.selectedGradeScale,),
                Gradedistribution(distributionGrades: distributionGrades,),
                Hoursdistribution(distributionHours: distributionHours),
                IncompleteInfo(incompleteinfo: cubit.inCompleteInfo()),
              ],
            ),
          ),
        );
      }
    );
  }
}