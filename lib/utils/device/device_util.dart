import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class DeviceUtils {
  DeviceUtils._();

  /// Get device screen width
  static double getWidth(BuildContext context) {
    return MediaQuery.of(context).size.width;
  }

  /// Get device screen height
  static double getHeight(BuildContext context) {
    return MediaQuery.of(context).size.height;
  }

  /// Optional: Get device orientation
  static Orientation getOrientation(BuildContext context) {
    return MediaQuery.of(context).orientation;
  }

  static String dateFormat(DateTime date) {
    return DateFormat("MMM d, y").format(date);
  }
}
