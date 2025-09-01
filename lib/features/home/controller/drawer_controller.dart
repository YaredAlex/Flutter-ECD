import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AsideDrawerController extends GetxController {
  final scaffoldKey = GlobalKey<ScaffoldState>();

  final expandedIndex = (-1).obs;

  final selectedSubnav = Rxn<Map<String, dynamic>>();

  void openEndDrawer() {
    scaffoldKey.currentState?.openEndDrawer();
  }

  void closeEndDrawer() {
    Navigator.of(scaffoldKey.currentContext!).maybePop();
  }

  void toggleExpand(int index) {
    if (expandedIndex.value == index) {
      expandedIndex.value = -1;
    } else {
      expandedIndex.value = index;
    }
  }

  void selectSubnav(Map<String, dynamic> item) {
    selectedSubnav.value = item;
    // optionally close drawer after selection:
    // closeEndDrawer();
  }
}
