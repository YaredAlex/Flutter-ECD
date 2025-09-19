import 'package:ecd/common/abstact_base/form_content.dart';
import 'package:ecd/common/dialog/confirmation.dart';
import 'package:ecd/common/abstact_base/base_form_controller.dart';
import 'package:ecd/common/popups/popup_service.dart';
import 'package:ecd/utils/parser/field.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class FormLayoutController extends GetxController {
  int totalSteps = 0;
  bool isInitialized = false;
  RxList<String> stepTitles = <String>[].obs;
  GlobalKey<FormState>? currentFormKey;
  Map<String, GlobalKey<FormState>> formKeys = {};
  final BaseFormController formContentController;
  //Form input values
  final fieldValues = <String, dynamic>{}.obs;
  final RxBool isSubmitting = false.obs;
  FormLayoutController({
    required this.formContentController,
  });
  @override
  void onInit() {
    ever(formContentController.isLoading, (loading) {
      if (loading == false) {
        initForm();
      }
    });
    super.onInit();
  }

  void initForm() {
    if (isInitialized) return;
    stepTitles.value = formContentController.getStepTitles();
    totalSteps = stepTitles.length;
    valid.assignAll(List<bool>.filled(totalSteps, false));
    //track completed form
    completed.assignAll(List<bool>.filled(totalSteps, false));
    isInitialized = true;
  }

  final current = 0.obs;
  final RxList<bool> valid = <bool>[].obs;
  final RxList<bool> completed = <bool>[].obs;

  final PageController pageController = PageController();

  bool get isLast => current.value == totalSteps - 1;

  GlobalKey<FormState> getFormKey(String step) {
    debugPrint("formkey for step ${step}");
    if (formKeys.containsKey(step)) {
      currentFormKey = formKeys[step];
      debugPrint("match found for step ${step}");
      return formKeys[step]!;
    }
    formKeys[step] = GlobalKey<FormState>();
    currentFormKey = formKeys[step];
    return formKeys[step]!;
  }

  // void setFormKey(GlobalKey<FormState> key) {
  //   String step = stepTitles[current.value];
  //   if (formKeys.containsKey(step)) {
  //     currentFormKey = formKeys[step];
  //     key = formKeys[step]!;
  //   } else {
  //     key = formKeys[step] = key;
  //     currentFormKey = key;
  //   }
  // }

  /// This initialization happens when DynamicForm is created!
  void initFieldsValue(List<Field> fields) {
    for (final f in fields) {
      if (!fieldValues.containsKey(f.fieldname)) {
        fieldValues[f.fieldname] = Rxn<dynamic>();
        formContentController.baseEdit
            ?.populateFieldValues(f, fieldValues[f.fieldname]);
      }
    }
  }

  void initCustomFieldsValue(String fieldname, FormValueView formValueView) {
    if (!fieldValues.containsKey(fieldname)) {
      Rx<FormValueView> value = Rx<FormValueView>(formValueView);
      fieldValues[fieldname] = value;
      formContentController.baseEdit
          ?.populateCustomFieldValue(fieldname, value);
    }
  }

  void goTo(int index) {
    if (!(getFormKey(stepTitles[current.value]).currentState?.validate() ??
        false)) return;

    if (currentFormKey!.currentState?.validate() ?? false) return;
    if (index < 0 || index >= totalSteps) return;
    current.value = index;
    pageController.jumpToPage(index);
  }

  void moveNext() async {
    if (!(getFormKey(stepTitles[current.value]).currentState?.validate() ??
        false)) return;
    if (current.value == totalSteps) return;

    // Populate tabs for the next step before moving
    formContentController.populateTabs(current.value + 1, fieldValues);

    if (current.value < totalSteps - 1) {
      current.value++;

      await pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  void movePrev() async {
    if (current.value > 0) {
      current.value--;
      await pageController.previousPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
      // pageController.animateToPage(
      //   current.value,
      //   duration: const Duration(milliseconds: 300),
      //   curve: Curves.easeInOut,
      // );
    }
    // //
    // String step = stepTitles[current.value];
    // currentFormKey = formKeys[step];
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
    fieldValues[fieldname] = val;
  }

  void onSubmit() async {
    if (!(currentFormKey!.currentState?.validate() ?? false)) return;
    isSubmitting.value = true;
    // debugPrint("from form controller $fieldValues");
    final sub = await showConfirmationDialog(
      title: "Submit",
      middleText: "Are you sure you want to submit?",
    );
    if (!sub) {
      isSubmitting.value = false;
      return;
    }
    try {
      final values = fieldValues.map(
          (key, value) => MapEntry(key, value is Rx ? value.value : value));
      String res = await formContentController.onSubmit(values);
      Get.back();
    } catch (e) {
      PopupService.showError(
        title: "Failed",
        message: "$e",
      );
    } finally {
      isSubmitting.value = false;
    }
  }

  @override
  void onClose() {
    pageController.dispose();
    super.onClose();
  }
}
