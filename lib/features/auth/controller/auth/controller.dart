import 'package:ecd/features/auth/view/login/login.dart';
import 'package:ecd/features/home/view/home/home.dart';
import 'package:ecd/utils/services/api_service.dart';
import 'package:ecd/utils/snackbar/api_error.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class AuthController extends GetxController {
  final emailCtrl = TextEditingController();
  final passwordCtrl = TextEditingController();

  var rememberMe = false.obs;
  var isLoading = false.obs;
  var obscurePassword = true.obs;

  var user = Rxn<Map<String, dynamic>>();
  final storage = GetStorage();

  @override
  void onInit() {
    super.onInit();
    _loadUserFromStorage();
    _checkExistingSession();
  }

  void toggleRemember() {
    rememberMe.value = !rememberMe.value;
  }

  void togglePassword() {
    obscurePassword.value = !obscurePassword.value;
  }

  void _loadUserFromStorage() {
    final storedUser = storage.read("user");
    if (storedUser != null) {
      user.value = Map<String, dynamic>.from(storedUser);
    }
  }

  void _saveUser(Map<String, dynamic> data) {
    user.value = data;
    storage.write("user", data);
  }

  void logout() {
    user.value = null;
    storage.remove("user");
    Get.offAll(() => LoginPage());
  }

  Future<void> login() async {
    isLoading.value = true;
    try {
      // Get.offAll(() => HomePage());
      // return;
      final res = await ApiService().post("/method/login", data: {
        'usr': emailCtrl.text.trim(),
        'pwd': passwordCtrl.text.trim()
      });

      if (res['message'] == "Logged In") {
        // fetch extra user info after login
        final loggedUser =
            await ApiService().get("/method/frappe.auth.get_logged_user");

        final userName = loggedUser['message'];
        final userInfo =
            (await ApiService().get("/resource/User/$userName"))['data'];
        debugPrint("User Info: $userInfo");

        _saveUser({
          "username": userInfo["username"],
          "roles": userInfo["roles"],
          "firstName": userInfo["first_name"],
          "fullName": userInfo["full_name"],
          "email": emailCtrl.text.trim(),
        });

        Get.offAll(() => HomePage());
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

  /// Check if already logged in
  Future<void> _checkExistingSession() async {
    isLoading.value = true;
    try {
      final res = await ApiService().get("/method/frappe.auth.get_logged_user");
      if (res != null && res['message'] != null) {
        if (user.value != null) {
          Get.offAll(() => HomePage());
        }
      }
    } catch (e) {
      isLoading.value = false;
      showApiError(e);
    } finally {
      isLoading.value = false;
    }
  }
}
