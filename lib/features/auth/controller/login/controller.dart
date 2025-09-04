import 'package:ecd/features/home/view/home/home.dart';
import 'package:ecd/utils/services/api_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AuthController extends GetxController {
  final emailCtrl = TextEditingController();
  final passwordCtrl = TextEditingController();

  var rememberMe = false.obs;
  var isLoading = false.obs;
  var obscurePassword = true.obs;

  void toggleRemember() => rememberMe.value = !rememberMe.value;
  void toggleObscure() => obscurePassword.value = !obscurePassword.value;

  Future<void> login() async {
    isLoading.value = true;
    try {
      final success =
          await _login(emailCtrl.text.trim(), passwordCtrl.text.trim());

      if (success) {
        Get.to(() => HomePage());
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

  Future<bool> _login(String email, String password) async {
    final res = await ApiService()
        .post("/method/login", data: {'usr': email, 'pwd': password});
    print(res);
    if (res['message'] == "Logged In") {
      return true;
    }
    return false;
  }
}
