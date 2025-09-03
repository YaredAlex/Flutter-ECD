import 'package:ecd/common/form/controller/any_form_controller.dart';
import 'package:ecd/common/popups/popup_service.dart';
import 'package:ecd/utils/parser/field.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class FormLayoutController extends GetxController {
  late int totalSteps;
  late List<String> stepTitles;
  GlobalKey<FormState>? currentFormKey;
  Map<String, GlobalKey<FormState>> formKeys = {};
  final AnyFormController formContentController;
  //Form input values
  final values = <String, dynamic>{}.obs;

  FormLayoutController({
    required this.formContentController,
  });

  void initForm() {
    stepTitles = formContentController.getStepTitles();
    totalSteps = stepTitles.length;
    valid.assignAll(List<bool>.filled(totalSteps, false));
    //track completed form
    completed.assignAll(List<bool>.filled(totalSteps, false));
  }

  final current = 0.obs;
  final RxList<bool> valid = <bool>[].obs;
  final RxList<bool> completed = <bool>[].obs;

  late final PageController pageController = PageController();

  bool get isLast => current.value == totalSteps - 1;

  GlobalKey<FormState> getFormKey(String step) {
    if (formKeys.containsKey(step)) {
      currentFormKey = formKeys[step];
      return formKeys[step]!;
    }
    formKeys[step] = GlobalKey<FormState>();
    currentFormKey = formKeys[step];
    return formKeys[step]!;
  }

  void setFormKey(GlobalKey<FormState> key) {
    String step = stepTitles[current.value];
    if (formKeys.containsKey(step)) {
      currentFormKey = formKeys[step];
      key = formKeys[step]!;
    } else {
      key = formKeys[step] = key;
      currentFormKey = key;
    }
  }

  /// This initialization happens when DynamicForm is created!
  void initFieldsValue(List<Field> fields) {
    for (final f in fields) {
      values[f.fieldname] = Rxn<dynamic>();
    }
  }

  void goTo(int index) {
    if (!(currentFormKey!.currentState?.validate() ?? false)) return;

    if (currentFormKey!.currentState?.validate() ?? false) return;
    if (index < 0 || index >= totalSteps) return;
    current.value = index;
    pageController.jumpToPage(index);
  }

  void moveNext() {
    if (!(currentFormKey!.currentState?.validate() ?? false)) return;

    if (current.value == totalSteps) formContentController.onSubmit();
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
    //changecurrent formkey
    String step = stepTitles[current.value];
    currentFormKey = formKeys[step];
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

  /// update field value
  void updateValue(String fieldname, dynamic val) {
    values[fieldname] = val;
  }

  void onSubmit() async {
    String res = formContentController.onSubmit();
    if (res == "success") {
      // show success
      await PopupService.showSuccess(
        title: "Saved",
        message: "Your center has been created.",
        duration: Duration(seconds: 2),
      );
    } else {
      // show error
      PopupService.showError(
        title: "Failed",
        message: "Unable to save. Check your network.",
        duration: Duration(seconds: 3),
      );
    }
  }

  @override
  void onClose() {
    pageController.dispose();
    super.onClose();
  }
}
