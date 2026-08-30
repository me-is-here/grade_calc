// ignore_for_file: file_names

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grade_calc/components/Drawer.dart';
import 'package:grade_calc/cubit/GradeCubit.dart';
import 'package:grade_calc/cubit/GradeState.dart';

class Gradeconversion extends StatefulWidget {
  const Gradeconversion({super.key});

  @override
  State<Gradeconversion> createState() => _GradeconversionState();
}

class _GradeconversionState extends State<Gradeconversion> {
  final Map<String, TextEditingController> controllers = {};

  @override
  void dispose() {
    for (final controller in controllers.values) {
      controller.dispose();
    }

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GradeCubit, GradeState>(
      builder: (context, state) {
        final cubit = context.read<GradeCubit>();
        final gradePoints = state.selectedGradeScale.scale;
        return Scaffold(
          appBar: AppBar(
            title: const Text("Grade Scale"),
          ),
          drawer: MyDrawer(currentPage: AppPage.gradeConversion),
          body: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(10),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: List.generate(
                  gradePoints.length,
                  (index) {
                    final grade = gradePoints.keys.elementAt(index);
                    final points = gradePoints[grade]!;
                    final controller = controllers.putIfAbsent(
                      grade,
                      () => TextEditingController(text: points.toString(),),
                    );
                    return Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        SizedBox(
                          width: 50,
                          child: Text(
                            grade,
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                        const Text("=>"),
                        const SizedBox(width: 20),
                        SizedBox(
                          width: 50,
                          child: TextField(
                            controller: controller,
                            keyboardType: const TextInputType.numberWithOptions(decimal: true,),
                            inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'^\d+\.?\d{0,2}'),),],
                            onChanged: (value) {
                              final newPoints = double.tryParse(value);
                              if (newPoints == null) return;
                              cubit.updateGrade(grade, newPoints,);
                            },
                            decoration: const InputDecoration(
                              isDense: true,
                              contentPadding: EdgeInsets.symmetric(horizontal: 1,),
                              border: InputBorder.none,
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}