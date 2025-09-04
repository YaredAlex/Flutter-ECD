import 'package:ecd/common/app_bar/app_bar_search.dart';
import 'package:ecd/features/home/controller/drawer/drawer_controller.dart';
import 'package:ecd/features/home/view/drawer/drawer.dart';
import 'package:ecd/utils/device/colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ListScafold extends StatelessWidget {
  final Widget body;
  final Function(String) onSearch;
  final String title;
  final String tag;
  ListScafold(
      {super.key,
      required this.body,
      required this.onSearch,
      required this.title,
      required this.tag});

  @override
  Widget build(BuildContext context) {
    final drawerController = Get.put(AsideDrawerController(), tag: tag);
    return Scaffold(
        endDrawer: const RightAsideDrawer(),
        key: drawerController.scaffoldKey,
        backgroundColor: CColors.backgroudPrimary,
        appBar: AppBarWithSearch(
          onSearch: onSearch,
          title: title,
          showDrawer: drawerController.openEndDrawer,
        ),
        body: body);
  }
}
