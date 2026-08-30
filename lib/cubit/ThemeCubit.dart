import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grade_calc/repository/gradeRepository.dart';

class ThemeCubit extends Cubit<ThemeMode> {
  Graderepository repository;
  ThemeCubit(this.repository) : super(repository.loadTheme());
  void toggle(){
    emit(state == ThemeMode.light ? ThemeMode.dark : ThemeMode.light);
    repository.saveTheme(state);
  }
}