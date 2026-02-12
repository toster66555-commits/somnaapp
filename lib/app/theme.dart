import 'package:flutter/material.dart';

// Брендовые цвета из вашего ТЗ.
const Color brandBlue = Color(0xFF01287D);
const Color brandGray = Color(0xFFD7D2D2);
const Color brandWhite = Color(0xFFFFFFFF);

ThemeData buildSomnaTheme() {
  return ThemeData(
    useMaterial3: true,
    scaffoldBackgroundColor: brandWhite,
    colorScheme: const ColorScheme.light(
      primary: brandBlue,
      onPrimary: brandWhite,
      surface: brandWhite,
      onSurface: brandBlue,
    ),
    appBarTheme: const AppBarTheme(
      centerTitle: true,
      backgroundColor: brandWhite,
      foregroundColor: brandBlue,
      elevation: 0,
    ),
    inputDecorationTheme: const InputDecorationTheme(
      border: OutlineInputBorder(),
    ),
  );
}
