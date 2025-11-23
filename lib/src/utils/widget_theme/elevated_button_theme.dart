import 'package:ayam_gepuk_food/src/utils/theme/colors.dart';
import 'package:flutter/material.dart';

class TElevatedButtonTheme {
  TElevatedButtonTheme._();

  static final lightElevatedButtonTheme = ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
                    elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadiusGeometry.circular(30.0)
                      ),
                      foregroundColor: Colors.white,
                      backgroundColor: tPage2,
                      side: BorderSide(color: tPage2),
                      padding: EdgeInsets.symmetric(vertical: 18.0),
                    ),
  );
}