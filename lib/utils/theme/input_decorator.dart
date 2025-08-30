import 'package:ecd/utils/device/colors.dart';
import 'package:ecd/utils/device/size.dart';
import 'package:flutter/material.dart';

class CInputDecoration {
  CInputDecoration._();

  static InputDecorationTheme lightDecoration = InputDecorationTheme(
    contentPadding: const EdgeInsets.all(CSizes.paddingMD),
    iconColor: CColors.iconSeconary,
    enabledBorder: OutlineInputBorder(
      borderSide: const BorderSide(color: CColors.inputBorder),
      borderRadius: BorderRadius.circular(CSizes.radiusLg),
    ),
    focusedBorder: OutlineInputBorder(
      borderSide: const BorderSide(color: CColors.inputBorder),
      borderRadius: BorderRadius.circular(CSizes.radiusLg),
    ),
    errorBorder: OutlineInputBorder(
      borderSide: const BorderSide(color: CColors.stateError),
      borderRadius: BorderRadius.circular(CSizes.radiusLg),
    ),
    disabledBorder: OutlineInputBorder(
      borderSide: const BorderSide(color: Colors.grey),
      borderRadius: BorderRadius.circular(12.0),
    ),
    border: OutlineInputBorder(
      borderSide: const BorderSide(color: CColors.inputBorder),
      borderRadius: BorderRadius.circular(CSizes.radiusLg),
    ),
  );

  static InputDecorationTheme darkDecoration = InputDecorationTheme(
    contentPadding: const EdgeInsets.all(CSizes.paddingMD),
    enabledBorder: OutlineInputBorder(
      borderSide: const BorderSide(color: CColors.inputBorder),
      borderRadius: BorderRadius.circular(CSizes.radiusLg),
    ),
    focusedBorder: OutlineInputBorder(
      borderSide: const BorderSide(color: CColors.inputBorder),
      borderRadius: BorderRadius.circular(CSizes.radiusLg),
    ),
    errorBorder: OutlineInputBorder(
      borderSide: const BorderSide(color: CColors.stateError),
      borderRadius: BorderRadius.circular(CSizes.radiusLg),
    ),
    disabledBorder: OutlineInputBorder(
      borderSide: const BorderSide(color: Colors.grey),
      borderRadius: BorderRadius.circular(12.0),
    ),
    border: OutlineInputBorder(
      borderSide: const BorderSide(color: CColors.inputBorder),
      borderRadius: BorderRadius.circular(CSizes.radiusLg),
    ),
  );
}
