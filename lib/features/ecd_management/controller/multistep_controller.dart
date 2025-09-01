import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MultiStepController extends GetxController {
  final int totalSteps;
  MultiStepController({required this.totalSteps}) {
    valid.assignAll(List<bool>.filled(totalSteps, false));
    completed.assignAll(List<bool>.filled(totalSteps, false));
  }

  final current = 0.obs;
  final RxList<bool> valid = <bool>[].obs;
  final RxList<bool> completed = <bool>[].obs;

  late final PageController pageController = PageController();

  bool get isLast => current.value == totalSteps - 1;

  void goTo(int index) {
    if (index < 0 || index >= totalSteps) return;
    current.value = index;
    pageController.jumpToPage(index);
  }

  void moveNext() {
    if (current.value < totalSteps - 1) {
      current.value++;
      pageController.animateToPage(
        current.value,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  void movePrev() {
    if (current.value > 0) {
      current.value--;
      pageController.animateToPage(
        current.value,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  void setValid(int index, bool value) {
    if (index < 0 || index >= totalSteps) return;
    valid[index] = value;
    valid.refresh();
  }

  void completeStep(int index) {
    if (index < 0 || index >= totalSteps) return;
    completed[index] = true;
    completed.refresh();
  }

  /// Mark current as complete and move next (or keep on last page)
  void completeCurrentAndNext() {
    completeStep(current.value);
    if (!isLast) moveNext();
  }

  @override
  void onClose() {
    pageController.dispose();
    super.onClose();
  }
}
