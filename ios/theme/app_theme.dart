
import 'package:flutter/material.dart';

class AppTheme {
  static const Color primaryColor = Color.fromARGB(255, 185, 103, 252);
  static const Color backgroundColor = Color(0xFFF5F5FC);
  static const Color lavenderColor = Color(0xFFE6E2FF);
  static const Color headingColor = Color.fromARGB(255, 159, 16, 255);
  static const Color successColor = Color(0xFF32956A);

  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    scaffoldBackgroundColor: backgroundColor,
    colorScheme: ColorScheme.fromSeed(
      seedColor: primaryColor,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: backgroundColor,
      foregroundColor: Color.fromARGB(255, 159, 16, 255),
      elevation: 0,
    ),
  );
}
