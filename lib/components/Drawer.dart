import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grade_calc/cubit/GradeCubit.dart';
import 'package:grade_calc/pages/Calculators.dart';
import 'package:grade_calc/pages/DashBoard.dart';
import 'package:grade_calc/pages/GradeConversion.dart';
import 'package:grade_calc/pages/Grades.dart';
import 'package:grade_calc/pages/Settings.dart';

enum AppPage{
  grades,
  calculators,
  gradeConversion,
  dashboard,
  settings,
} 
class MyDrawer extends StatelessWidget {
  const MyDrawer({
    super.key,
    required this.currentPage,
  });
  final AppPage currentPage;
  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            children: [
              Container(
                height: 110,
                padding: EdgeInsets.only(top: 70, bottom: 10),
                width: double.infinity,
                color: Theme.brightnessOf(context) == Brightness.dark ? Colors.transparent : Colors.blue.shade900,
                  child: Text(
                  "Student Hub",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              if (currentPage != AppPage.grades)
                ListTile(
                  leading: const Icon(Icons.school),
                  title: const Text("Grades"),
                  onTap: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const Grades(),
                      ),
                    );
                  },
                ),
              if (currentPage != AppPage.gradeConversion)
                ListTile(
                  leading: const Icon(Icons.change_circle),
                  title: const Text("Default Grade Scale"),
                  onTap: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const Gradeconversion(),
                      ),
                    );
                  },
                ),
              if (currentPage != AppPage.calculators)
                ListTile(
                  leading: const Icon(Icons.calculate),
                  title: const Text("Calculators"),
                  onTap: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const Calculators(),
                      ),
                    );
                  },
                ),
              if (currentPage != AppPage.dashboard && !context.read<GradeCubit>().state.privacyMode)
                ListTile(
                  leading: const Icon(Icons.bar_chart),
                  title: const Text("Statistics"),
                  onTap: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const Dashboard(),
                      ),
                    );
                  },
                ),
            ],
          ),
          Column(
            children: [
              if (currentPage != AppPage.settings)
                ListTile(
                  leading: const Icon(Icons.settings),
                  title: const Text("Settings"),
                  onTap: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const Settings(),
                      ),
                    );
                  },
                ),
              SizedBox(height: 30,)
            ],
          )
        ],
      ),
    );
  }
}