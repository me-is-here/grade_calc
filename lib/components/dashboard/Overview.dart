import 'package:flutter/material.dart';
import 'package:grade_calc/modules/Semester.dart';
import 'package:grade_calc/theme/AppColors.dart';

class Overview extends StatelessWidget {
  const Overview({super.key, required this.totalSemesters, required this.cgpa, required this.totalCreditHour, required this.totalSubjects});
  final List<Semester> totalSemesters;
  final double cgpa;
  final int totalCreditHour;
  final int totalSubjects;
  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.symmetric(vertical: 5, horizontal: 10),
      child: Container(
        padding: EdgeInsets.all(15),
        width: double.infinity,
        decoration: BoxDecoration(
          color: Theme.of(context).brightness == Brightness.light ? AppColors.lightStatices : AppColors.darkStatices,
          border: Border.all(width: 2),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            Column(
              children: [
                Text("Overview", textAlign: TextAlign.center, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold,),),
                Row(
                  children: [
                    Expanded(child: Text("CGPA:"),),
                    Expanded(child: Text(cgpa.toStringAsFixed(2), textAlign: TextAlign.right,),),
                  ],
                ),
                Row(
                  children: [
                    Expanded(child: Text("Total Credit Hours:"),),
                    Expanded(child: Text(totalCreditHour.toString(), textAlign: TextAlign.right,),),
                  ],
                ),
                Row(
                  children: [
                    Expanded(child: Text("Total Subjects Taken:"),),
                    Expanded(child: Text(totalSubjects.toString(), textAlign: TextAlign.right,),),
                  ],
                ),
                Row(
                  children: [
                    Expanded(child: Text("Total Semesters Taken:"),),
                    Expanded(child: Text(totalSemesters.length.toString(), textAlign: TextAlign.right,),),
                  ],
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}