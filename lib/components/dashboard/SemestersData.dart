import 'package:flutter/material.dart';
import 'package:grade_calc/modules/GradeScale.dart';
import 'package:grade_calc/modules/Semester.dart';
import 'package:grade_calc/theme/AppColors.dart';

class Semestersdata extends StatelessWidget {
  const Semestersdata({super.key, required this.totalSemesters, required this.scale});
  final List<Semester> totalSemesters;
  final GradeScale scale;
  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.symmetric(vertical: 5, horizontal: 10),
      child: Container(
        padding: EdgeInsets.all(10),
        width: double.infinity,
        decoration: BoxDecoration(
          color: Theme.of(context).brightness == Brightness.light ? AppColors.lightStatices : AppColors.darkStatices,
          border: Border.all(width: 2),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            if(totalSemesters.isEmpty)Text("You Didn't Add Any Semesters Yet!", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),)
            else ...[
              Text("Semesters' Grades", textAlign: TextAlign.center, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold,),),
              ...List.generate(
                totalSemesters.length, 
                (index){
                  return Row(
                    children: [
                      Expanded(child: Text("${totalSemesters[index].name} GPA: ", textAlign: TextAlign.start,)),
                      Expanded(child: Text(totalSemesters[index].calcGPA(scale: scale), textAlign: TextAlign.end))
                    ],
                  );
                },
              ),
            ]
          ]
        ),
      ),
    );
  }
}