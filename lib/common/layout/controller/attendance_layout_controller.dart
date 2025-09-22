import 'package:ecd/common/abstact_base/form_content.dart';
import 'package:ecd/common/dialog/confirmation.dart';
import 'package:ecd/common/popups/popup_service.dart';
import 'package:ecd/utils/mixin_consumer/base_attendance_controller.dart';
import 'package:ecd/utils/parser/field.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AttendanceLayoutController extends GetxController {
  int totalSteps = 0;
  RxList<String> stepTitles = <String>[].obs;
  GlobalKey<FormState>? currentFormKey;
  Map<String, GlobalKey<FormState>> formKeys = {};
  final BaseAttendanceController attendanceContentController;
  //Form input values
  final fieldValues = <String, dynamic>{}.obs;
  final RxBool isSubmitting = false.obs;
  AttendanceLayoutController({
    required this.attendanceContentController,
  });

  @override
  void onInit() {
    ever(attendanceContentController.isLoading, (loading) {
      if (loading == false) {
        initForm();
      }
    });
    super.onInit();
  }

  void initForm() {
    stepTitles.value = attendanceContentController.getStepTitles();
    totalSteps = 2;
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
      if (!fieldValues.containsKey(f.fieldname)) {
        fieldValues[f.fieldname] = Rxn<dynamic>();
        attendanceContentController.baseEdit
            ?.populateFieldValues(f, fieldValues[f.fieldname]);
      }
    }
  }

  void initCustomFieldsValue(String fieldname, FormValueView formValueView) {
    if (!fieldValues.containsKey(fieldname)) {
      Rx<FormValueView> value = Rx<FormValueView>(formValueView);
      fieldValues[fieldname] = value;
      debugPrint("from custom field FieldValue ${fieldValues[fieldname]}");
      attendanceContentController.baseEdit
          ?.populateCustomFieldValue(fieldname, value);
    }
  }

  void moveNext() async {
    if (!(currentFormKey!.currentState?.validate() ?? false)) return;
    if (current.value == totalSteps) return;

    //fetch and populate data from current attendanceContentController
    attendanceContentController.populateTabs(current.value + 1, fieldValues);
    if (current.value < totalSteps - 1) {
      current.value++;
      await pageController.nextPage(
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
    //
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
    fieldValues[fieldname] = val;
  }

  void onSubmit() async {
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
      String res = await attendanceContentController.onSubmit(fieldValues);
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
