import 'package:ecd/common/abstact_base/base_form_controller.dart';
import 'package:ecd/common/popups/popup_service.dart';
import 'package:ecd/features/ecd_management/child_profile/controller/child_profile_edit.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AddChildController extends BaseFormController {
  ChildProfileEdit? childEdit;
  AddChildController({this.childEdit}) {
    baseEdit = childEdit;
    init();
  }

  @override
  String get docType => "Child Profile";

  @override
  String get storageKey => "Child Profile Form";
  @override
  Future<String> onSubmit(Map<String, dynamic> fieldValues) async {
    try {
      if (baseEdit == null) {
        await submitFormWithFile(fieldValues);
      } else {
        await updateFormWithFile(baseEdit!.getId, fieldValues);
      }

      await PopupService.showSuccess(
        title: "Saved",
        message: "Chile Profile ${baseEdit == null ? "created" : "edited"}.",
      );
      return "success";
    } catch (e) {
      debugPrint.printError(info: "$e");
      rethrow;
    }
  }

  @override
  void populateTabs(int index, RxMap<String, dynamic> fieldValues) {
    // No dynamic tab population needed for this form
    return;
  }
}
