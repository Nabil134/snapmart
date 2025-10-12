import 'package:flutter/material.dart';
import 'package:snapmart/utils/theme/text_theme.dart';

import '../constant/colors.dart';

class UAppTheme{
  UAppTheme._();
  /*light Theme*/
static ThemeData lightTheme=ThemeData(
  splashColor: Colors.transparent,
  highlightColor: Colors.transparent,
  hoverColor: Colors.transparent,
  useMaterial3: true,
  scaffoldBackgroundColor: UColors.light,
  textTheme: UTextTheme.lightTextTheme,
  primaryColor:Color(0xffB81736),
  // ElevatedButton Theme
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: UColors.primaryColor,
      foregroundColor: Colors.white, // text/icon color
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 14),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      textStyle: const TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w600,
      ),
    ),
  ),
);
/*light Theme*/
/*dark Theme*/
  static ThemeData darkTheme=ThemeData(
    splashColor: Colors.transparent,
    highlightColor: Colors.transparent,
    hoverColor: Colors.transparent,
    useMaterial3: true,
    scaffoldBackgroundColor: UColors.dark,
    textTheme: UTextTheme.darkTextTheme,
    primaryColor:Color(0xffB81736),
    // ElevatedButton Theme
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: UColors.primaryColor,
        foregroundColor: UColors.textBlack, // text/icon color
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 14),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        textStyle: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
      ),
    ),

  );
/*dark Theme*/
}