import 'package:get/get.dart';
import 'package:flutter/material.dart';

void showApiError(dynamic error) {
  String message;

  if (error is Exception) {
    message = error.toString().replaceFirst("Exception: ", "");
  } else if (error is String) {
    message = error;
  } else {
    message = "Something went wrong.";
  }

  Get.snackbar(
    "Error",
    message,
    backgroundColor: Colors.red.withOpacity(0.8),
    colorText: Colors.white,
    snackPosition: SnackPosition.BOTTOM,
    margin: const EdgeInsets.all(12),
    borderRadius: 8,
    duration: const Duration(seconds: 3),
  );
}
