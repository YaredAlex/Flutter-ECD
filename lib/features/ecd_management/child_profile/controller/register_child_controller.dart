import 'package:ecd/common/abstact_base/base_form_controller.dart';
import 'package:ecd/common/abstact_base/base_model.dart';
import 'package:ecd/common/popups/popup_service.dart';
import 'package:ecd/utils/services/api_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AddChildController extends BaseFormController {
  BaseModel? model;
  AddChildController({this.model}) {
    initialValue = model;
    init();
  }

  @override
  String get docType => "Child Profile";

  @override
  String get storageKey => "Child Profile Form";
  @override
  Future<String> onSubmit(Map<String, dynamic> fieldValues) async {
    try {
      final values = fieldValues.map(
          (key, value) => MapEntry(key, value is Rx ? value.value : value));
      final res = await ApiService().post("/resource/$docType", data: values);
      await PopupService.showSuccess(
        title: "Saved",
        message: "Your center has been created.",
      );
      Get.back();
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
