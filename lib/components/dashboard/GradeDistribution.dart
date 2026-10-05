import 'package:flutter/material.dart';
import 'package:grade_calc/modules/Subject.dart';
import 'package:grade_calc/theme/AppColors.dart';

class Gradedistribution extends StatelessWidget {
  const Gradedistribution({super.key, required this.distributionGrades});
  final Map<String, List<Subject>> distributionGrades;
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
        child: ExpansionTile(
          splashColor: Colors.transparent,
          collapsedShape: const RoundedRectangleBorder(),
          shape: const RoundedRectangleBorder(),
          title: Text("View Subjects Grades Distribution"),
          children: [  
            Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Text("Grade", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),),
                    Text("Number of Subjects", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),)
                  ],
                ),
                ...List.generate(
                  distributionGrades.length, 
                  (index){
                    final grade = distributionGrades.keys.elementAt(index);
                    return ExpansionTile(
                      tilePadding: EdgeInsets.all(0),
                      splashColor: Colors.transparent,
                      collapsedShape: const RoundedRectangleBorder(),
                      shape: const RoundedRectangleBorder(),
                      title: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          Text(distributionGrades.keys.elementAt(index)),
                          Text("${distributionGrades[distributionGrades.keys.elementAt(index)]!.length}")
                        ],
                      ),
                      children: [
                        if(distributionGrades[grade]!.isNotEmpty)Row(
                          children: [
                            Expanded(child: Text("Subject", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),)),
                            SizedBox(width: 100,child: Text("Credit Hours",textAlign: TextAlign.center, style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),)),
                            SizedBox(width: 50,child: Text("Grade",textAlign: TextAlign.end, style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),)),
                          ],
                        ),
                        ...List.generate(
                          distributionGrades[grade]!.length, 
                          (index2) {
                            final subject = distributionGrades[grade]![index2];
                            return Row(
                              children: [
                                Expanded(child: Text(subject.name, textAlign: TextAlign.left,),),
                                SizedBox(
                                  width: 60,
                                  child: Text("${subject.creditHours}", textAlign: TextAlign.center,),
                                ),
                                SizedBox(
                                  width: 50,
                                  child: Text(subject.grade!, textAlign: TextAlign.center,),
                                ),
                              ],
                            );
                          }
                        )
                      ],
                    );
                  },
                )
              ]
            ),
          ]
        ),
      ),
    );
  }
}