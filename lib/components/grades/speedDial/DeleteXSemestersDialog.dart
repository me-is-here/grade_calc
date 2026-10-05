import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grade_calc/cubit/GradeCubit.dart';
import 'package:grade_calc/theme/AppColors.dart';

class Deletexsemestersdialog extends StatefulWidget {
  const Deletexsemestersdialog({super.key});

  @override
  State<Deletexsemestersdialog> createState() => _DeletexsemestersdialogState();
}

class _DeletexsemestersdialogState extends State<Deletexsemestersdialog> {

  void openDialog(BuildContext context, GradeCubit cubit) {
    final controller = TextEditingController();

    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setDialog) {
            return AlertDialog(
              title: const Text(
                "Enter Number of Semesters to Delete",
              ),
              content: TextField(
                controller: controller,
                onChanged: (_) {
                  setDialog(() {});
                },
                keyboardType: TextInputType.number,
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                  LengthLimitingTextInputFormatter(2),
                ],
                decoration: const InputDecoration(
                  labelText: "Number of semesters",
                  border: OutlineInputBorder(),
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: const Text("Cancel"),
                ),
                TextButton(
                  onPressed: controller.text.isEmpty
                      ? null
                      : () {
                          Navigator.pop(context);

                          cubit.deleteXSemesters(
                            numberOfSemesters: int.parse(
                              controller.text,
                            ),
                          );
                        },
                  child: const Text("Delete"),
                ),
              ],
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<GradeCubit>();
    return FloatingActionButton(
      tooltip: "Delete Many Semesters",
      backgroundColor: Theme.of(context).brightness == Brightness.dark ? AppColors.darkRedButton : AppColors.lightRedButton,
      mini: true,
      onPressed: () => openDialog(context, cubit),
      child: Icon(Icons.delete),
    );
  }
}