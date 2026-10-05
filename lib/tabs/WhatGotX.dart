import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grade_calc/cubit/GradeCubit.dart';
import 'package:grade_calc/cubit/GradeState.dart';

class Whatgotx extends StatefulWidget {
  const Whatgotx({super.key});

  @override
  State<Whatgotx> createState() => _WhatgotxState();
}


class _WhatgotxState extends State<Whatgotx> {
  @override
  void dispose(){
    super.dispose();
    creditHours.dispose();
    gpa.dispose();
    totalCreditHours.dispose();
    cgpa.dispose();
  }
  late final TextEditingController creditHours;
  late final TextEditingController gpa;
  late final TextEditingController totalCreditHours;
  late final TextEditingController cgpa;
  @override
  void initState(){
    super.initState();
    creditHours = TextEditingController();
    gpa = TextEditingController();
    totalCreditHours = TextEditingController();
    cgpa = TextEditingController();
  }
  double result = 0;
  void calc(GradeCubit cubit){
    int? newHours = int.tryParse(creditHours.text);
    int? newTotalHours = int.tryParse(totalCreditHours.text);
    double? newGPA = double.tryParse(gpa.text);
    double? newCGPA = double.tryParse(cgpa.text);
    if(newGPA == null || newHours == null || newHours == 0 || cubit.state.privacyMode && (newCGPA == null || newTotalHours == null))return;
    setState(() {
      result = cubit.state.privacyMode ? (newGPA * newHours + (newCGPA! * newTotalHours!)) / (newHours + newTotalHours) : (newGPA * newHours + cubit.totalPoints) / (newHours + cubit.totalCreditHour);
    });
  }
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GradeCubit, GradeState>(
      builder: (context, state) {
        final cubit = context.read<GradeCubit>();
        return SizedBox(
          width: double.infinity,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if(state.privacyMode) ...[
                Text(
                  "Enter the Total Credit Hours:",
                  style: TextStyle(
                    fontWeight: FontWeight.w500,
                    fontSize: 20
                  ),
                ),
                Container(
                  padding: EdgeInsets.all(5),
                  width: 270,
                  child: TextField(
                    onChanged: (value) => calc(cubit),
                    controller: totalCreditHours,
                    inputFormatters: [
                      FilteringTextInputFormatter.digitsOnly,
                      LengthLimitingTextInputFormatter(3)
                    ],
                    decoration: InputDecoration(
                      border: OutlineInputBorder(borderSide: BorderSide(width: 2)),
                      hintText: "Enter the Total Credit Hours",
                    ),
                  ),
                ),
                Container(height: 20,),
                
                Text(
                  "Enter the CGPA:",
                  style: TextStyle(
                    fontWeight: FontWeight.w500,
                    fontSize: 20
                  ),
                ),
                

                Container(
                  padding: EdgeInsets.all(5),
                  width: 270,
                  child: TextField(
                    onChanged: (value) => calc(cubit),
                    controller: cgpa,
                    inputFormatters: [
                      FilteringTextInputFormatter.allow(RegExp(r'^\d+\.?\d{0,2}')),
                    ],
                    decoration: InputDecoration(
                      border: OutlineInputBorder(borderSide: BorderSide(width: 2)),
                      hintText: "Enter the CGPA",
                    ),
                  ),
                ),
                
                Container(height: 20,),
              ],
              
              Text(
                "Enter the semester credit hours:",
                style: TextStyle(
                  fontWeight: FontWeight.w500,
                  fontSize: 20
                ),
              ),
              Container(
                padding: EdgeInsets.all(5),
                width: 270,
                child: TextField(
                  onChanged: (value) => calc(cubit),
                  controller: creditHours,
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly,
                    LengthLimitingTextInputFormatter(2),
                  ],
                  decoration: InputDecoration(
                    border: OutlineInputBorder(borderSide: BorderSide(width: 2)),
                    hintText: "Enter the credit hours",
                  ),
                ),
              ),
              Container(height: 20,),
              Text(
                "Enter the GPA you got:",
                style: TextStyle(
                  fontWeight: FontWeight.w500,
                  fontSize: 20
                ),
              ),
              Container(
                padding: EdgeInsets.all(5),
                width: 270,
                child: TextField(
                  onChanged: (value) => calc(cubit),
                  controller: gpa,
                  inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'^\d+\.?\d{0,2}'))],
                  decoration: InputDecoration(
                    border: OutlineInputBorder(borderSide: BorderSide(width: 2)),
                    hintText: "Enter the GPA",
                  ),
                ),
              ),
              Text(
                textAlign: TextAlign.center,
                (gpa.text == "" ? "" : "You will get ${result.toStringAsFixed(2)} CGPA next semester if you get ${gpa.text}")
              )
            ],
          ),
        );
      }
    );
  }
}