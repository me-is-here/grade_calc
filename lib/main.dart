import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grade_calc/cubit/GradeCubit.dart';
import 'package:grade_calc/cubit/ThemeCubit.dart';
import 'package:grade_calc/modules/GradeScale.dart';
import 'package:grade_calc/modules/Semester.dart';
import 'package:grade_calc/modules/Subject.dart';
import 'package:grade_calc/repository/gradeRepository.dart';
import 'package:grade_calc/pages/grades.dart';
import 'package:grade_calc/theme/AppTheme.dart';
import 'package:hive_ce_flutter/hive_ce_flutter.dart';

//  flutter build apk --release
// flutter build apk --release --split-per-abi

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  Hive.registerAdapter(SubjectAdapter());
  Hive.registerAdapter(SemesterAdapter());
  Hive.registerAdapter(GradeScaleAdapter());
  final repository = Graderepository();
  await repository.init();
  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => GradeCubit(repository),),
        BlocProvider(create: (_) => ThemeCubit(repository),),
      ],
      child: const MyApp(),
    )
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ThemeCubit, ThemeMode>(
      builder: (context, thememode) {
        return MaterialApp(
          theme: lightTheme,
          darkTheme: darkTheme,
          themeMode: thememode,
          debugShowCheckedModeBanner: false,
          home: Grades(),
        );
      }
    );
  }
}