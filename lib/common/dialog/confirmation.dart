import 'package:flutter/material.dart';
import 'package:get/get.dart';

Future<bool> showConfirmationDialog({
  String title = "Confirm",
  String middleText = "Are you sure?",
  String confirmText = "Yes",
  String cancelText = "No",
  Color confirmColor = Colors.green,
  Color cancelColor = Colors.grey,
}) async {
  bool result = false;

  await Get.dialog(
    AlertDialog(
      surfaceTintColor: Colors.white,
      title: Text(title),
      content: Text(middleText),
      actions: [
        TextButton(
          onPressed: () {
            result = false;
            Get.back();
          },
          child: Text(
            cancelText,
            style: TextStyle(color: cancelColor),
          ),
        ),
        ElevatedButton(
          onPressed: () {
            result = true;
            Get.back();
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: confirmColor,
          ),
          child: Text(
            confirmText,
            style: const TextStyle(color: Colors.white),
          ),
        ),
      ],
    ),
    barrierDismissible: false,
  );

  return result;
}
