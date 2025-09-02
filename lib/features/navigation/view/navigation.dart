import 'package:ecd/features/home/view/home/home.dart';
import 'package:ecd/features/navigation/controller/controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MainPage extends StatelessWidget {
  final NavigationController navController = Get.put(NavigationController());

  MainPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: HomePage());
  }
}
