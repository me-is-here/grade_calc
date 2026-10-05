import 'package:flutter/material.dart';
import 'package:grade_calc/modules/Semester.dart';
import 'package:grade_calc/theme/AppColors.dart';

class IncompleteInfo extends StatelessWidget {
  const IncompleteInfo({super.key, required this.incompleteinfo});

  final Map<String, Semester> incompleteinfo;
  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.symmetric(vertical: 5, horizontal: 10),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 10),
        decoration: BoxDecoration(
          border: Border.all(width: 2),
          
          color: Theme.of(context).brightness == Brightness.light ? AppColors.lightStatices : AppColors.darkStatices,
          borderRadius: BorderRadius.circular(12)
        ),
        child: ExpansionTile(
          splashColor: Colors.transparent,
          collapsedShape: const RoundedRectangleBorder(),
          shape: const RoundedRectangleBorder(),
          title: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Incomplete Semester Info: "),
              Text(incompleteinfo.length.toString()),
            ],
          ),
          children: [
            if(incompleteinfo.isEmpty)Text("Nothing is messing, keep it up!")
            else ...incompleteinfo.values.map(
                (semester){
                  return ExpansionTile(
                    splashColor: Colors.transparent,
                      collapsedShape: const RoundedRectangleBorder(),
                      shape: const RoundedRectangleBorder(),
                    title: Text(semester.name),
                    children: [
                      if(semester.subjects.isEmpty) Text("You didn't add any subjects to this semester yet!", textAlign: TextAlign.center,)
                      else Column(
                        children: [
                          Row(
                            children: [
                              Expanded(child: Text("Subject", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),)),
                              SizedBox(width: 120,child: Text("Credit Hours",textAlign: TextAlign.center, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),)),
                              SizedBox(width: 120,child: Text("Grade",textAlign: TextAlign.center, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),)),
                            ],
                          ),
                          ...semester.subjects.map(
                            (subject){
                              return Row(
                                children: [
                                  Expanded(child: Text(subject.name)),
                                  SizedBox(width: 120, child: Text(subject.creditHours != null ? subject.creditHours.toString() : "Missing", textAlign: TextAlign.center,)),
                                  SizedBox(width: 120, child: Text(subject.grade != null ? subject.grade.toString() : "Missing", textAlign: TextAlign.center,)),
                                ],
                              );
                            }
                          )
                        ]
                      ),
                    ],
                  );
                }
              ),
              SizedBox(height: 20,)
            ],
          )
        ),
    );
  }
}