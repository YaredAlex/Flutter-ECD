import 'package:flutter/material.dart';

class CColors {
  CColors._();
  static const Color primary = Color(0xff007B45);
  static const Color primary200 = Color(0xff99CAB5);
  static const Color primary100 = Color(0xffE6F2EC);
  static const Color backgroudPrimary = Color(0xffF5F5F5);
  static const LinearGradient backgroudGradient = LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: [
        backgroudPrimary,
        primary100,
      ]);
  static const Color headingText = Color(0xff2D2F32);
  static const Color headingMedium = Color(0xff4E5359);
  static const Color titleLarge = Color(0xff2D2F32);
  static const Color titleMedium = Color(0xff4E5359);

  static const Color titleText = Color(0xff4E5359);
  static const Color bodyText = Color(0xff4E5359);
  static const Color bodyTextMuted = Color(0xff969696);
  static const Color inputBorder = Color(0xffD0D0D0);
  static const Color iconPrimary = Color(0xff66B08F);
  static const Color iconSeconary = Color(0xff4E5359);
  static const Color stateError = Color(0xffC3211D);
  static const Color stateErrorLight = Color(0xffFFE5E5);
  static const Color stateSuccessLight = Color(0xffEAFFEC);
}
