import 'package:ecd/utils/device/colors.dart';
import 'package:flutter/material.dart';

class CTextTheme {
  static const TextTheme lightText = TextTheme(
      headlineLarge: TextStyle(
          fontSize: 32,
          fontWeight: FontWeight.w700,
          color: CColors.headingText),
      headlineMedium: TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.bold,
          color: CColors.headingMedium),
      headlineSmall: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w500,
          color: CColors.headingText),
      titleLarge: TextStyle(
          fontSize: 18, fontWeight: FontWeight.bold, color: CColors.titleLarge),
      titleMedium: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.normal,
          color: CColors.titleMedium),
      titleSmall: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.normal,
          color: CColors.titleText),
      bodyLarge: TextStyle(
          fontSize: 14, fontWeight: FontWeight.w500, color: CColors.titleText),
      bodyMedium: TextStyle(
          fontSize: 14, fontWeight: FontWeight.normal, color: CColors.bodyText),
      bodySmall: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          color: CColors.bodyTextMuted),
      labelMedium: TextStyle(
          fontWeight: FontWeight.normal, fontSize: 12, color: Colors.black),
      labelSmall: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w500,
          color: CColors.bodyTextMuted));

  static const TextTheme darkText = TextTheme(
      headlineLarge: TextStyle(
          fontSize: 32, fontWeight: FontWeight.bold, color: Colors.white),
      headlineMedium: TextStyle(
          fontSize: 24, fontWeight: FontWeight.w500, color: Colors.white),
      headlineSmall: TextStyle(
          fontSize: 18, fontWeight: FontWeight.w500, color: Colors.white),
      titleLarge: TextStyle(
          fontSize: 16, fontWeight: FontWeight.w500, color: Colors.white),
      titleMedium: TextStyle(
          fontSize: 16, fontWeight: FontWeight.normal, color: Colors.white),
      titleSmall: TextStyle(
          fontSize: 16, fontWeight: FontWeight.normal, color: Colors.grey),
      bodyLarge: TextStyle(
          fontSize: 14, fontWeight: FontWeight.w500, color: Colors.white),
      bodyMedium: TextStyle(
          fontSize: 14, fontWeight: FontWeight.normal, color: Colors.white),
      bodySmall: TextStyle(
          fontSize: 14, fontWeight: FontWeight.w500, color: Colors.grey),
      labelMedium: TextStyle(
          fontWeight: FontWeight.normal, fontSize: 12, color: Colors.white),
      labelSmall: TextStyle(
          fontSize: 12, fontWeight: FontWeight.w500, color: Colors.grey));
}
