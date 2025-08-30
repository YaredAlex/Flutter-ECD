import 'package:ecd/utils/device/colors.dart';
import 'package:ecd/utils/theme/app_theme.dart';
import 'package:ecd/utils/theme/button_theme.dart';
import 'package:ecd/utils/theme/card_theme.dart';
import 'package:ecd/utils/theme/input_decorator.dart';
import 'package:ecd/utils/theme/navigation_theme.dart';
import 'package:ecd/utils/theme/text_theme.dart';
import 'package:flutter/material.dart';

class CTheme {
  static ThemeData lightTheme = ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: Colors.white,
      textTheme: CTextTheme.lightText,
      brightness: Brightness.light,
      elevatedButtonTheme: CButtonTheme.lightElevatedButton,
      primaryColor: CColors.primary,
      inputDecorationTheme: CInputDecoration.lightDecoration,
      navigationBarTheme: CNavigationTheme.navigationBarThemeData,
      // switchTheme: CSwitchListTheme.lightSwitchList,
      appBarTheme: CAppBarTheme.lightAppbarTheme,
      cardTheme: CCardTheme.lightCardTheme);

  static ThemeData darkTheme = ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: CColors.backgroudPrimary,
      textTheme: CTextTheme.darkText,
      brightness: Brightness.dark,
      elevatedButtonTheme: CButtonTheme.darkElevatedButton,
      primaryColor: CColors.primary,
      inputDecorationTheme: CInputDecoration.darkDecoration,
      // switchTheme: CSwitchListTheme.darkSwitchList,
      appBarTheme: CAppBarTheme.darkAppbarTheme);
}
