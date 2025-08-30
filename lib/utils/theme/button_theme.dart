import 'package:ecd/utils/device/colors.dart';
import 'package:ecd/utils/device/size.dart';
import 'package:flutter/material.dart';

class CButtonTheme {
  static ElevatedButtonThemeData lightElevatedButton = ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
    padding: const EdgeInsets.fromLTRB(16, 4, 16, 4),
    elevation: 0,
    backgroundColor: CColors.primary,
    foregroundColor: Colors.white,
    textStyle: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
    shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(CSizes.radiusLg)),
  ));

  static ElevatedButtonThemeData darkElevatedButton = ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
    padding: const EdgeInsets.fromLTRB(16, 4, 16, 4),
    elevation: 0,
    backgroundColor: CColors.primary,
    foregroundColor: Colors.white,
    textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
    shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(CSizes.radiusLg)),
  ));
}
