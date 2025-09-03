import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'popup_message.dart';

class PopupService {
  PopupService._();

  static Future<void> show({
    required String title,
    String message = '',
    bool success = true,
    Duration duration = const Duration(seconds: 2),
    bool barrierDismissible = true,
    bool showCloseButton = true,
    VoidCallback? onDismiss,
  }) async {
    // If a dialog is already open, close it first (optional).
    // We use rootNavigator to ensure dialog pops the top-most
    try {
      await Get.dialog(
        PopupMessage(
          title: title,
          message: message,
          success: success,
          duration: duration,
          showCloseButton: showCloseButton,
          onDismiss: onDismiss,
        ),
        barrierDismissible: barrierDismissible,
        name: 'popup_message',
      );
    } catch (e) {
      // ignore if calling while another transition is in progress
    }
  }

  static Future<void> showSuccess({
    required String title,
    String message = '',
    Duration duration = const Duration(seconds: 2),
    bool barrierDismissible = true,
    bool showCloseButton = true,
    VoidCallback? onDismiss,
  }) =>
      show(
        title: title,
        message: message,
        success: true,
        barrierDismissible: barrierDismissible,
        showCloseButton: showCloseButton,
        onDismiss: onDismiss,
      );

  static Future<void> showError({
    required String title,
    String message = '',
    Duration duration = const Duration(seconds: 2),
    bool barrierDismissible = true,
    bool showCloseButton = true,
    VoidCallback? onDismiss,
  }) =>
      show(
        title: title,
        message: message,
        success: false,
        barrierDismissible: barrierDismissible,
        showCloseButton: showCloseButton,
        onDismiss: onDismiss,
      );
}
