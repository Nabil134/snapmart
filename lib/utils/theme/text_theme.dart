import 'package:flutter/material.dart';

import '../constant/colors.dart';



class UTextTheme{
  UTextTheme._();
  /*lightTheme*/
  static TextTheme lightTextTheme=TextTheme(
    headlineLarge: TextStyle().copyWith(
      fontSize: 24,
      fontWeight: FontWeight.w700,
      color: UColors.light,
    ),
    headlineMedium: TextStyle().copyWith(
      fontSize: 24,
      fontWeight: FontWeight.w600,
      color: UColors.light,
    ),
    titleLarge: TextStyle().copyWith( //Favorite AppBar
      fontWeight: FontWeight.w700,
      fontSize: 18,
      color: UColors.light,
    ),
    titleMedium: TextStyle().copyWith(//Cart Appbar
      fontWeight: FontWeight.w600,
      fontSize: 17,
      color: UColors.light,
    ),
    titleSmall: TextStyle().copyWith(//Cart Favorite Count Icon
      fontWeight: FontWeight.w600,
      fontSize: 14,
      color: UColors.light,
    ),
    // HintText
    bodySmall: TextStyle().copyWith(
      fontSize: 17,
      fontWeight: FontWeight.w600,
      color: Colors.grey,
    ),
    // HintText
  );
/*lightTheme*/
/*darkTheme*/
  static TextTheme darkTextTheme=TextTheme(
    headlineLarge: TextStyle().copyWith(
      fontSize: 24,
      fontWeight: FontWeight.w700,
      color: UColors.dark,
    ),
    headlineMedium: TextStyle().copyWith(
      fontSize: 24,
      fontWeight: FontWeight.w600,
      color: UColors.dark,
    ),
    titleLarge: TextStyle().copyWith(//FavoriteAppBar
      fontWeight: FontWeight.w700,
      fontSize: 18,
      color: UColors.dark,
    ),
    titleMedium: TextStyle().copyWith(//CartAppBar
      fontWeight: FontWeight.w600,
      fontSize: 17,
      color: UColors.dark,
    ),
    titleSmall: TextStyle().copyWith(//Cart Favorite Count Icon
      fontWeight: FontWeight.w600,
      fontSize: 14,
      color: UColors.dark,
    ),
    // HintText
    bodySmall: TextStyle().copyWith(
      fontSize: 17,
      fontWeight: FontWeight.w600,
      color:Colors.grey,
    ),
    // HintText
  );
/*darkTheme*/
}