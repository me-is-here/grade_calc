import 'package:flutter/material.dart';

ThemeData lightTheme = ThemeData(
  brightness: Brightness.light,
  
  appBarTheme: AppBarTheme(
    backgroundColor: Colors.blue.shade900,
    titleTextStyle: TextStyle(
      color: const Color.fromARGB(255, 255, 255, 255),
      fontSize: 20,
      fontWeight: FontWeight.w500,
    ),
    iconTheme: IconThemeData(color: Colors.white),
  ),
  colorScheme:  ColorScheme.light(
    primary: Colors.blue.shade900,
    secondary: Colors.orange,
    surface: Colors.white,
  )
);
ThemeData darkTheme = ThemeData(
  brightness: Brightness.dark,
  cardTheme: CardThemeData(
    color: Color(0xFF1E1E2C)
  ),
  colorScheme: ColorScheme.dark(
    primary: Colors.blue, 
    secondary: Colors.orange,
    surface: Color(0xFF121212),
    surfaceContainer: Color.fromARGB(255, 26, 30, 50),
  )
);

