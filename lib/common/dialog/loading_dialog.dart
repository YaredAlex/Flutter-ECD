import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// Show a loading dialog with a spinner
void showLoadingDialog({String message = "Loading..."}) {
  Get.dialog(
    PopScope(
      canPop: true,
      child: Dialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const CircularProgressIndicator(),
              const SizedBox(width: 20),
              Flexible(child: Text(message)),
            ],
          ),
        ),
      ),
    ),
    barrierDismissible: false,
  );
}

void hideLoadingDialog() {
  if (Get.isDialogOpen ?? false) {
    debugPrint("Closing");
    Get.back();
  }
}
