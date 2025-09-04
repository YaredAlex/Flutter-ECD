import 'package:ecd/features/home/controller/drawer/drawer_controller.dart';
import 'package:ecd/features/home/view/drawer/drawer.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ScaffoldWithDrawer extends StatelessWidget {
  final Widget body;
  final Color? backgroundColor;
  final PreferredSizeWidget? appBar;
  final String tag;
  ScaffoldWithDrawer(
      {required this.body,
      this.backgroundColor,
      this.appBar,
      required this.tag});
  final drawerController =
      Get.put(AsideDrawerController(), tag: 'uniqueTagForScreen');
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      endDrawer: const RightAsideDrawer(),
      key: drawerController.scaffoldKey,
      backgroundColor: backgroundColor,
      appBar: appBar,
      body: body,
    );
  }
}
