import 'package:ecd/utils/device/colors.dart';
import 'package:flutter/material.dart';

class CNavigationTheme {
  CNavigationTheme._();
  static NavigationBarThemeData navigationBarThemeData = NavigationBarThemeData(
    backgroundColor: Colors.white,
    indicatorColor: CColors.primary100,
    elevation: 0,
    height: 65,

    iconTheme: MaterialStateProperty.resolveWith((states) {
      if (states.contains(MaterialState.selected)) {
        return const IconThemeData(color: CColors.primary, size: 28);
      }
      return const IconThemeData(color: CColors.bodyTextMuted, size: 24);
    }),

    // Label styles
    labelTextStyle: MaterialStateProperty.resolveWith((states) {
      if (states.contains(MaterialState.selected)) {
        return const TextStyle(
          color: CColors.primary,
          fontWeight: FontWeight.bold,
          fontSize: 14,
        );
      }
      return const TextStyle(
        color: CColors.bodyTextMuted,
        fontWeight: FontWeight.normal,
        fontSize: 12,
      );
    }),
  );
}
