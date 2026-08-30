import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:grade_calc/components/Drawer.dart';
import 'package:grade_calc/cubit/GradeCubit.dart';
import 'package:grade_calc/cubit/GradeState.dart';
import 'package:grade_calc/cubit/ThemeCubit.dart';

class Settings extends StatelessWidget {
  const Settings({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Settings"),
      ),
      drawer: MyDrawer(
        currentPage: AppPage.settings,
      ),
      body: Column(
        children: [
          const SizedBox(height: 20),

          // Appearance
          Container(
            padding: const EdgeInsets.all(10),
            child: BlocBuilder<ThemeCubit, ThemeMode>(
              builder: (context, themeMode) {
                final themeCubit = context.read<ThemeCubit>();

                return Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      "Dark Mode",
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Switch(
                      value: themeMode == ThemeMode.dark,
                      onChanged: (_) {
                        themeCubit.toggle();
                      },
                    ),
                  ],
                );
              },
            ),
          ),

          const SizedBox(height: 20),

          // Privacy Mode
          Container(
            padding: const EdgeInsets.all(16),
            child: BlocBuilder<GradeCubit, GradeState>(
              builder: (context, state) {
                final cubit = context.read<GradeCubit>();

                return Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      "Privacy Mode",
                      style: TextStyle(
                        fontSize: 18,
                      ),
                    ),
                    Switch(
                      value: state.privacyMode,
                      onChanged: (_) {
                        cubit.togglePrivacyMode();
                      },
                    ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}