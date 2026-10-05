import 'package:flutter/material.dart';
import 'package:grade_calc/modules/GradeScale.dart';
import 'package:grade_calc/modules/Semester.dart';
import 'package:hive_ce_flutter/hive_ce_flutter.dart';

class Graderepository {
  late Box _box;

  Future<void> init() async {
    _box = await Hive.openBox("gradesData");
  }
  Future<void> saveSemesters(List<Semester> semesters) async {
    await _box.put("semesters", semesters);
  }
  List<Semester> loadSemesters() {
    final data = _box.get("semesters");
    if(data == null)return [];
    return List<Semester>.from(data);
  }
  Future<void> saveGradeScale(GradeScale scale) async {
    await _box.put("gradeScale", scale);
  } 
  GradeScale? loadGradeScale(){
    final scale = _box.get("gradeScale");
    return scale;
  }
  Future<void> clearState() async {
    await _box.clear();
  }

  Future<void> saveTheme(ThemeMode themeMode) async {
    await _box.put("themeMode", themeMode == ThemeMode.light ? "light" : "dark");
  }

  Future<void> savePrivacyMode(bool privacyMode) async {
    await _box.put("privacyMode", privacyMode);
  }

  bool loadPrivacyMode(){
    final privacyMode = _box.get("privacyMode");
    return privacyMode ?? false;
  }

  Future<void> saveCustomScales(List<GradeScale> scales) async{
    await _box.put("customScales", scales);
  }

  List<GradeScale> loadCusomScales() {
    final data = _box.get("customScales");
    if (data == null) return [];
    return List<GradeScale>.from(data);
  }

  Future<void> savePrivacyCover(String privacyCover) async {
    await _box.put("privacyCover", privacyCover);
  }

  String loadPrivacyCover(){
    String? cover = _box.get("privacyCover");
    return cover ?? "***";
  }

  ThemeMode loadTheme(){
    final theme = _box.get("themeMode");
    return theme == "dark" ? ThemeMode.dark : ThemeMode.light;
  }
}