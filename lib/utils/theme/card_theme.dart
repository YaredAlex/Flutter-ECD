import 'package:flutter/material.dart';

class CCardTheme {
  CCardTheme._();
  static CardTheme lightCardTheme = CardTheme(
    color: Colors.white,
    shadowColor: Colors.black26,
    elevation: 3,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(16),
    ),
  );

  static CardTheme darkCardTheme = CardTheme(
    color: const Color(0xFF1E1E1E),
    shadowColor: Colors.black87,
    elevation: 3,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(16),
    ),
  );
}
