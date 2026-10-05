import 'package:flutter/material.dart';
import 'package:grade_calc/modules/Subject.dart';
import 'package:grade_calc/theme/AppColors.dart';

class Hoursdistribution extends StatelessWidget {
  const Hoursdistribution({super.key, required this.distributionHours});
  final Map<String, List<Subject>> distributionHours;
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
          title: Text("View Subjects Hours Distribution"),
          children: [  
            Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Text("Credit Hours", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),),
                    Text("Number of Subjects", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),)
                  ],
                ),
                ...List.generate(
                  distributionHours.length, 
                  (index){
                    final grade = distributionHours.keys.elementAt(index);
                    return ExpansionTile(
                      splashColor: Colors.transparent,
                      collapsedShape: const RoundedRectangleBorder(),
                      shape: const RoundedRectangleBorder(),
                      title: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          Text(distributionHours.keys.elementAt(index)),
                          Text("${distributionHours[distributionHours.keys.elementAt(index)]!.length}")
                        ],
                      ),
                      children: [
                        Row(
                          children: [
                            Expanded(child: Text("Subject", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),)),
                            SizedBox(width: 100,child: Text("Credit Hours",textAlign: TextAlign.center, style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),)),
                            SizedBox(width: 50,child: Text("Grade",textAlign: TextAlign.end, style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),)),
                          ],
                        ),
                        ...List.generate(
                          distributionHours[grade]!.length, 
                          (index2) {
                            final subject = distributionHours[grade]![index2];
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