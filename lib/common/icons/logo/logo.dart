import 'package:flutter/material.dart';

class LogoWidget {
  LogoWidget._();

  static Widget primaryLogo() {
    return Image.asset(
      'assets/images/logo.png',
      width: 150,
      height: 63,
      fit: BoxFit.contain,
    );
  }

  static Widget secondaryLogo() {
    return Image.asset(
      'assets/images/logo.png',
      width: 119,
      height: 50,
      fit: BoxFit.contain,
    );
  }

  static Widget smallLogo() {
    return Image.asset(
      'assets/images/logo.png',
      width: 95,
      height: 40,
      fit: BoxFit.contain,
    );
  }
}
