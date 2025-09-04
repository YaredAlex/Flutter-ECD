import 'package:ecd/features/auth/controller/login/controller.dart';
import 'package:ecd/features/auth/view/login/login.dart';
import 'package:ecd/features/home/controller/drawer/drawer_controller.dart';
import 'package:ecd/utils/theme/theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

void main() {
  Get.put(AuthController());
  // Get.put(AsideDrawerController());
  runApp(const APP());
}

class APP extends StatelessWidget {
  const APP({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ECD Management',
      themeMode: ThemeMode.light,
      theme: CTheme.lightTheme,
      darkTheme: CTheme.darkTheme,
      home: LoginPage(),
    );
  }
}
