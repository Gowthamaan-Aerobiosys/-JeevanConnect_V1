import 'package:flutter/material.dart';
import 'app_palette.dart';

class AppTextTheme {
  static TextTheme textTheme = const TextTheme(
    displayLarge: TextStyle(fontSize: 70, color: AppPalette.black),
    displayMedium: TextStyle(fontSize: 50, color: AppPalette.black),
    displaySmall: TextStyle(fontSize: 40, color: AppPalette.black),
    headlineLarge: TextStyle(fontSize: 30, color: AppPalette.black),
    headlineMedium: TextStyle(fontSize: 25, color: AppPalette.black),
    headlineSmall: TextStyle(fontSize: 20, color: AppPalette.black),
    labelLarge: TextStyle(fontSize: 18, color: AppPalette.black),
    labelMedium: TextStyle(fontSize: 16, color: AppPalette.black),
    labelSmall: TextStyle(fontSize: 14, color: AppPalette.black),
    bodyLarge: TextStyle(fontSize: 12, color: AppPalette.black),
    bodyMedium: TextStyle(fontSize: 8, color: AppPalette.black),
    bodySmall: TextStyle(fontSize: 6, color: AppPalette.black),
  );
}
