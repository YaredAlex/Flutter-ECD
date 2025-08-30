import 'package:get/get.dart';
import 'package:flutter/material.dart';

class MenuController extends GetxController with SingleGetTickerProviderMixin {
  late final AnimationController animController;
  final RxBool isOpen = false.obs;

  // duration can be tuned
  final Duration duration = const Duration(milliseconds: 400);

  @override
  void onInit() {
    super.onInit();
    animController = AnimationController(vsync: this, duration: duration);
    animController.addStatusListener((status) {
      isOpen.value = status == AnimationStatus.forward ||
          status == AnimationStatus.completed;
    });
  }

  Animation<double> get animation => animController;

  void open() => animController.forward();
  void close() => animController.reverse();
  void toggle() => isOpen.value ? close() : open();

  @override
  void onClose() {
    animController.dispose();
    super.onClose();
  }
}
