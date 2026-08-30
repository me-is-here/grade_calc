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
    return Padding(
      padding: const EdgeInsets.only(bottom: 48),
      child: Container(
        padding: EdgeInsets.only(left: 8),
        decoration: BoxDecoration(
          color: expand ? Theme.of(context).colorScheme.surface : Colors.transparent,
          borderRadius: BorderRadius.circular(15),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            if (expand) ...[
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    "Add Many Semesters",
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.onSurface,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Addmanysemestersdialog(),
                ],
              ),
      
              const SizedBox(height: 10),
      
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    "Add One Semester",
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.onSurface,
                    ),
                  ),
                  const SizedBox(width: 10),
                  FloatingActionButton(
                    mini: true,
                    heroTag: "Add a Semester",
                    onPressed: () {
                      context.read<GradeCubit>().addSemester();
                    },
                    child: const Icon(Icons.add),
                  ),
                ],
              ),
      
              const SizedBox(height: 10),
      
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    "Delete Many Semesters",
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.onSurface,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Deletexsemestersdialog(),
                ],
              ),
      
              const SizedBox(height: 10),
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
      ),
    );
  }
}