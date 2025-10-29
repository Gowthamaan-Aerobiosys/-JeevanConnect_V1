import 'package:flutter/material.dart';
import 'app_palette.dart';
import 'app_text_theme.dart';
import 'decoration.dart';

class AppThemeData {
  final ThemeData theme = ThemeData(
    useMaterial3: true,
    fontFamily: 'Teachers',
    scaffoldBackgroundColor: AppPalette.white,
    colorScheme: ColorScheme.fromSeed(
        seedColor: AppPalette.primary, primary: AppPalette.primary),
    textTheme: AppTextTheme.textTheme,
    inputDecorationTheme: InputDecorationTheme(
      errorStyle:
          AppTextTheme.textTheme.labelSmall!.copyWith(color: AppPalette.red),
      enabledBorder: const OutlineInputBorder(
        borderSide: WidgetDecoration.borderSideBlack,
        borderRadius: WidgetDecoration.borderRadius15,
      ),
    ),
    sliderTheme: const SliderThemeData(
      trackHeight: 18,
      activeTrackColor: AppPalette.blue,
      thumbColor: AppPalette.grey,
      thumbShape: RoundSliderThumbShape(enabledThumbRadius: 12),
    ),
    scrollbarTheme: ScrollbarThemeData(
      radius: WidgetDecoration.radius10,
      interactive: true,
      crossAxisMargin: 0.0,
      thickness: WidgetStateProperty.resolveWith((states) => 5.0),
      thumbVisibility: WidgetStateProperty.resolveWith((states) => true),
    ),
  );
}
