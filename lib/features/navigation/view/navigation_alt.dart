import 'package:ecd/features/ecd_management/view/ecd_management.dart';
import 'package:ecd/features/home/view/home.dart';
import 'package:ecd/features/navigation/controller/controller.dart';
import 'package:ecd/features/parenting_sessions/view/parenting_sessions.dart';
import 'package:ecd/features/shg_management/view/shg_management.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class MainPage extends StatelessWidget {
  final NavigationController navController = Get.put(NavigationController());

  final List<Widget> pages = [
    HomePage(),
    ECDPage(),
    ParentingPage(),
    SHGPage(),
  ];

  MainPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(() => pages[navController.currentIndex.value]),
      bottomNavigationBar: Obx(() => NavigationBar(
            selectedIndex: navController.currentIndex.value,
            onDestinationSelected: navController.changePage,
            destinations: const [
              NavigationDestination(
                icon: Icon(Iconsax.home),
                label: "Home",
              ),
              NavigationDestination(
                icon: Icon(Iconsax.shop),
                label: "ECD",
              ),
              NavigationDestination(
                icon: Icon(Iconsax.profile_2user),
                label: "Parenting",
              ),
              NavigationDestination(
                icon: Icon(Iconsax.people),
                label: "SHG",
              ),
            ],
          )),
    );
  }
}
