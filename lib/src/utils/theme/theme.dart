import 'package:ayam_gepuk_food/src/utils/widget_theme/elevated_button_theme.dart';
import 'package:ayam_gepuk_food/src/utils/widget_theme/outlined_button_theme.dart';
import 'package:flutter/material.dart';
import 'package:ayam_gepuk_food/src/utils/theme/text_theme.dart';

class TAppTheme {
  TAppTheme._();

  static ThemeData lightTheme = ThemeData(
    brightness: Brightness.light,
    textTheme: AppTextTheme.lightTextTheme,
    outlinedButtonTheme: TOutlinedButtonTheme.lightOutlinedButtonTheme,
    elevatedButtonTheme: TElevatedButtonTheme.lightElevatedButtonTheme,
  );
}