import 'package:ecd/features/auth/controller/api_service.dart';
import 'package:ecd/features/home/view/home/home.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AuthController extends GetxController {
  final emailCtrl = TextEditingController();
  final passwordCtrl = TextEditingController();

  var rememberMe = false.obs;
  var isLoading = false.obs;
  var obscurePassword = true.obs;

  final _api = ApiService();

  void toggleRemember() => rememberMe.value = !rememberMe.value;
  void toggleObscure() => obscurePassword.value = !obscurePassword.value;

  Future<void> login() async {
    // if (emailCtrl.text.isEmpty || passwordCtrl.text.isEmpty) {
    //   Get.snackbar("Error", "Email and password are required",
    //       snackPosition: SnackPosition.BOTTOM);
    //   return;
    // }

    isLoading.value = true;
    try {
      final success =
          await _api.login(emailCtrl.text.trim(), passwordCtrl.text.trim());
      Get.to(HomePage());
      if (success) {
        Get.snackbar("Success", "Logged in successfully!",
            snackPosition: SnackPosition.BOTTOM,
            backgroundColor: Colors.green,
            colorText: Colors.white);
      } else {
        Get.snackbar("Error", "Invalid credentials",
            snackPosition: SnackPosition.BOTTOM,
            backgroundColor: Colors.red,
            colorText: Colors.white);
      }
    } catch (e) {
      Get.snackbar("Error", "Something went wrong: $e",
          snackPosition: SnackPosition.BOTTOM);
    } finally {
      isLoading.value = false;
    }
  }
}
