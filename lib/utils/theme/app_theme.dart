import 'package:ecd/utils/device/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class CAppBarTheme {
  CAppBarTheme._();
  static const AppBarTheme lightAppbarTheme = AppBarTheme(
    systemOverlayStyle: SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
      statusBarBrightness: Brightness.light,
    ),
    backgroundColor: CColors.backgroudPrimary,
    foregroundColor: Colors.white,
    scrolledUnderElevation: 0,
    elevation: 0,
    iconTheme: IconThemeData(color: Colors.white),
  );

  static const AppBarTheme darkAppbarTheme = AppBarTheme(
    backgroundColor: CColors.primary,
    foregroundColor: Colors.white,
    scrolledUnderElevation: 0,
    elevation: 0,
    iconTheme: IconThemeData(color: Colors.white),
  );
}
