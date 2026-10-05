import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grade_calc/components/settings/gradescale/GradeScaleElement.dart';
import 'package:grade_calc/cubit/GradeCubit.dart';
import 'package:grade_calc/cubit/GradeState.dart';
import 'package:grade_calc/modules/GradeScale.dart';
import 'package:grade_calc/modules/constants/DefaultGrades.dart';

class GradeScaleMenu extends StatefulWidget {
  const GradeScaleMenu({super.key});

  @override
  State<GradeScaleMenu> createState() => _GradeScaleMenuState();
}

class _GradeScaleMenuState extends State<GradeScaleMenu> {
  @override
  Widget build(BuildContext context) {
    final cubit = context.read<GradeCubit>();
    String? checkValidScale(final List<TextEditingController> gradeNames, final TextEditingController scaleName, final List<TextEditingController> gradePoints, final TextEditingController incompleteGrade, final TextEditingController passOnlyGrade){
      if(gradePoints.isEmpty){return "You didn't add any grades yet!";}
      if(scaleName.text.trim() == ""){return "You didn't name the scale";}
      if(incompleteGrade.text.trim() == ""){return "You can't leave the incomplete grade empty";}
      if(passOnlyGrade.text.trim() == ""){return "You can't leave the pass only grade empty";}
      final s = <String>{};
      for(final name in gradeNames){
        String nameText = name.text.trim();
        if(!s.add(nameText) || nameText == incompleteGrade.text.trim() || nameText == passOnlyGrade.text.trim())return "The grade name ${name.text.trim()} is repeated more than once";
      }
      return null;
    }
    void showScale(GradeScale scale) {
      showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            title: Text(scale.name),
            content: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: scale.scale.entries.map((entry) {
                  return ListTile(
                    title: Text(entry.key),
                    visualDensity: VisualDensity(vertical: -4),
                    trailing: Text('${entry.value}'),
                  );
                }).toList(),
              ),
            ),
          );
        },
      );
    }
    void addNewScale(){
      bool editingGrade = false;
      int idx = 0;
      final scaleName = TextEditingController();
      final TextEditingController newGradeName = TextEditingController();
      final TextEditingController newGradePoints = TextEditingController();
      final TextEditingController incompleteGrade = TextEditingController(text: "I");
      final TextEditingController passOnlyGrade = TextEditingController(text: "P");
      final gradeNames = <TextEditingController>[];
      final gradePoints = <TextEditingController>[];
      showDialog(
        context: context, 
        builder: (context) => StatefulBuilder(
          builder: (context, setDialogState) => editingGrade ? 
          AlertDialog(
            title: Text("Edit Grade"),
            content: SizedBox(
            width: 400,
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: newGradeName,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(
                        borderSide: BorderSide(width: 2)
                      ),
                      labelText: "Grade name"
                    ),
                  ),
                ),
                SizedBox(width: 10,),
                Expanded(
                  child: TextField(
                    controller: newGradePoints,
                    inputFormatters: [
                      TextInputFormatter.withFunction(
                        (
                          (oldValue, newValue) => double.tryParse(newValue.text) != null || newValue.text == ""? newValue : oldValue
                        )
                      )
                    ],
                    decoration: InputDecoration(
                      border: OutlineInputBorder(
                        borderSide: BorderSide(width: 2)
                      ),
                      labelText: "Grade points"
                    ),
                  ),
                )
              ],
            ),
          ),
          actions: [
            TextButton(onPressed: (){setDialogState(() => editingGrade = false,);}, child: Text("Cancel")),
            TextButton(
              onPressed: (){
                gradeNames[idx].text = newGradeName.text == "" ? gradeNames[idx].text : newGradeName.text; 
                gradePoints[idx].text = newGradePoints.text == "" ? gradePoints[idx].text : newGradePoints.text; 
                setDialogState(() => editingGrade = false,);
                
              }, 
              child: Text("Save")
            ),
          ],
        )
        : 
        AlertDialog(
          title: Text("Create New Scale"),
          content: SizedBox(
            height: 400,
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Text("Enter The Scale Name"),
                  SizedBox(height: 10,),
                  TextField(
                    decoration: InputDecoration(
                      border: OutlineInputBorder(
                        borderSide: BorderSide(width: 3)
                      )
                    ),
                    controller: scaleName,
                  ),
                  TextButton(
                    onPressed: () {
                      setDialogState(() {
                        gradeNames.add(TextEditingController(text: "Grade ${gradeNames.length+1}"));
                        gradePoints.add(TextEditingController(text: "0.0"),);
                      });
                    }, 
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [Icon(Icons.add),Text("Add New Grade"),],
                    ),
                  ),
                  SingleChildScrollView(
                    child: Column( 
                      children: [
                        ...List.generate(
                          gradeNames.length, 
                          growable: true,
                          (index) => GradeScaleElement(
                            index: index,
                            gradeName: gradeNames[index],
                            gradePoints: gradePoints[index],
                            onDelete: () {
                              setDialogState((){
                                gradePoints[index].dispose();
                                gradeNames[index].dispose();
                                gradePoints.removeAt(index);
                                gradeNames.removeAt(index);
                              }
                              );

                            },
                            onEdit: () {
                              setDialogState(() {
                                editingGrade = true;
                                idx = index;
                                newGradeName.text = gradeNames[idx].text;
                                newGradePoints.text = gradePoints[idx].text;
                              },);
                            },
                          )
                        ),
                        Row(
                          children: [
                            Text("Incompelte grade: "),
                            Expanded(
                              child: TextField(
                                controller: incompleteGrade,
                              ),
                            ),
                          ],
                        ),
                        Row(
                          children: [
                            Text("pass only grade: "),
                            Expanded(
                              child: TextField(
                                controller: passOnlyGrade,
                              ),
                            ),
                          ],
                        ),
                      ]
                    )
                  )
                ],
              ),
            ),
          ),
          actions: [
            TextButton(onPressed: (){Navigator.pop(context);}, child: Text("Cancel")),
            TextButton(
              onPressed: (){
                final error = checkValidScale(gradeNames, scaleName, gradePoints, incompleteGrade, passOnlyGrade);
                if(error != null){
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(error)),
                  );
                  return;
                }
                Map<String, double> scale = {for(int i = 0; i < gradeNames.length; i++)gradeNames[i].text : double.parse(gradePoints[i].text)};
                scale[incompleteGrade.text.trim()] = 0.0;
                scale[passOnlyGrade.text.trim()] = 0.0;
                context.read<GradeCubit>().addNewScale(GradeScale(name: scaleName.text, scale: scale, incompleteGrade: incompleteGrade.text.trim(), passOnlyGrade: passOnlyGrade.text.trim()));
                Navigator.pop(context);
              }, 
              child: Text("Save")
            ),
          ],
        )
        )
        );
    }
    return BlocBuilder<GradeCubit, GradeState>(builder: (context, state) {
      return DropdownMenu<GradeScale>(
        initialSelection: cubit.state.selectedGradeScale,
        onSelected: (scale) {
          if (scale != null && scale != cubit.state.selectedGradeScale) {
            if(scale.scale.isNotEmpty){cubit.updateGradeScale(scale);}
            else{addNewScale();}
          }
        },
        dropdownMenuEntries: [
          ...defaultGradeScales.map(
            (scale) {
              return DropdownMenuEntry<GradeScale>(
                value: scale,
                label: scale.name,
                labelWidget: Row(
                  children: [
                    Expanded(
                      child: Text(scale.name),
                    ),
                    IconButton(
                      icon: const Icon(
                        Icons.visibility_outlined,
                        size: 20,
                      ),
                      tooltip: 'View scale',
                      onPressed: () {
                        showScale(scale);
                      },
                    ),
                  ],
                ),
              );
            },
          ),
          ...cubit.state.customScales.map(
            (scale) => DropdownMenuEntry(
              value: scale, 
              label: scale.name,
              labelWidget: Row(
                children: [
                  Expanded(
                    child: Text(scale.name),
                  ),
                  IconButton(
                    icon: const Icon(
                      Icons.visibility_outlined,
                      size: 20,
                    ),
                    tooltip: 'View scale',
                    onPressed: () {
                      showScale(scale);
                    },
                  ),
                  IconButton(
                    icon: Icon(
                      Icons.delete,
                      size: 20,
                      color: scale == cubit.state.selectedGradeScale ? const Color.fromARGB(179, 255, 245, 245) : Colors.red,
                    ),
                    tooltip: 'Delete scale',
                    onPressed: scale == cubit.state.selectedGradeScale ? 
                    (){ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("You can't delete the scale currently in use!"))
                    );} 
                    : 
                    () {cubit.removeGradeScale(scale);},
                  ),
                ],
              )
            )
          ),
          DropdownMenuEntry(value: GradeScale(name: "New Scale", scale: {}, incompleteGrade: "I", passOnlyGrade: "P"), label: "Add New Scale", leadingIcon: Icon(Icons.add))
        ]
      );
      } 
    );
  }
}