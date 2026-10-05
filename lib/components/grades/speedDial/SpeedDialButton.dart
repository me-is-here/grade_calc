import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grade_calc/components/grades/speedDial/AddManySemestersDialog.dart';
import 'package:grade_calc/components/grades/speedDial/DeleteXSemestersDialog.dart';
import 'package:grade_calc/cubit/GradeCubit.dart';

class SpeedDialButton extends StatefulWidget {
  const SpeedDialButton({super.key});

  @override
  State<SpeedDialButton> createState() => _SpeedDialButtonState();
}

class _SpeedDialButtonState extends State<SpeedDialButton> {
  bool expand = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 32),

      decoration: BoxDecoration(
        
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          if (expand) ...[
            Addmanysemestersdialog(),
            FloatingActionButton(
              mini: true,
              tooltip: "Add a Semester",
              heroTag: "Add a Semester",
              onPressed: () {
                context.read<GradeCubit>().addSemester();
              },
              child: const Icon(Icons.add),
            ),
            Deletexsemestersdialog(),
          ],
            
          FloatingActionButton(
            heroTag: "main",
            onPressed: () {
              setState(() {expand = !expand;});
            },
            child: Icon(
              expand ? Icons.close : Icons.add,
            ),
          ),
        ],
      ),
    );
  }
}