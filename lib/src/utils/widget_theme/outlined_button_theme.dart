import 'package:ayam_gepuk_food/src/utils/theme/colors.dart';
import 'package:flutter/material.dart';

class TOutlinedButtonTheme{
  TOutlinedButtonTheme._();

  static final lightOutlinedButtonTheme = OutlinedButtonThemeData(
    style: OutlinedButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadiusGeometry.circular(30.0)
          ),
          foregroundColor: Colors.white,
          backgroundColor: tSecondaryButtonColor,
          side: BorderSide(color: tSecondaryButtonColor),
          padding: EdgeInsets.symmetric(vertical: 18.0),
  ),
  );
}