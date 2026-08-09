import 'package:flutter/material.dart';
 
class AppTheme {
 
  static ThemeData lightTheme = ThemeData(
 
    useMaterial3: true,
 
    colorSchemeSeed: Colors.green,
 
    scaffoldBackgroundColor: const Color(0xffF4F6F8),
 
    appBarTheme: const AppBarTheme(
 
      centerTitle: true,
 
      elevation: 0,
 
      backgroundColor: Color(0xff2E7D32),
 
      foregroundColor: Colors.white,
 
    ),
 
    elevatedButtonTheme: ElevatedButtonThemeData(
 
      style: ElevatedButton.styleFrom(
 
        minimumSize: const Size(250,55),
 
        shape: RoundedRectangleBorder(
 
          borderRadius: BorderRadius.circular(20),
 
        ),
 
      ),
 
    ),
 
  );
 
}
 