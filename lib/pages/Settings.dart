import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:grade_calc/components/utility/Drawer.dart';
import 'package:grade_calc/components/settings/gradescale/GradeScaleMenu.dart';
import 'package:grade_calc/cubit/GradeCubit.dart';
import 'package:grade_calc/cubit/GradeState.dart';
import 'package:grade_calc/cubit/ThemeCubit.dart';

class Settings extends StatefulWidget {
  const Settings({super.key});

  @override
  State<Settings> createState() => _SettingsState();
}

class _SettingsState extends State<Settings> {
  late final TextEditingController privacyCoverController;

  @override
  void initState() {
    super.initState();

    final cubit = context.read<GradeCubit>();

    privacyCoverController = TextEditingController(
      text: cubit.state.privacyCover,
    );
  }

  @override
  void dispose() {
    privacyCoverController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Settings"),
      ),
      drawer: const MyDrawer(
        currentPage: AppPage.settings,
      ),
      body: Column(
        children: [
          const SizedBox(height: 20),

          // Appearance
          Container(
            padding: const EdgeInsets.symmetric(
              vertical: 5,
              horizontal: 10,
            ),
            child: BlocBuilder<ThemeCubit, ThemeMode>(
              builder: (context, themeMode) {
                final themeCubit = context.read<ThemeCubit>();

                return Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      "Dark Mode",
                      style: TextStyle(
                        fontSize: 20,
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

          // Privacy Mode
          Container(
            padding: const EdgeInsets.symmetric(
              vertical: 5,
              horizontal: 10,
            ),
            child: BlocBuilder<GradeCubit, GradeState>(
              builder: (context, state) {
                final cubit = context.read<GradeCubit>();

                return Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          "Privacy Mode",
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Switch(
                          value: state.privacyMode,
                          onChanged: (_) {
                            cubit.togglePrivacyMode();
                          },
                        ),
                      ],
                    ),

                    if (state.privacyMode)
                      Row(
                        children: [
                          Text("Privacy cover: ",
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w600,),
                          ),
                          Expanded(
                            child: TextField(
                              controller: privacyCoverController,
                              maxLength: 13,
                              onChanged: (privacyCover) {
                                cubit.savePrivacyCover(privacyCover);
                              },
                            ),
                          ),
                        ],
                      ),
                  ],
                );
              },
            ),
          ),

          // Grade Scale
          Container(
            padding: const EdgeInsets.symmetric(
              vertical: 5,
              horizontal: 10,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "Grade Scale",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const GradeScaleMenu(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}