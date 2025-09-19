import 'package:ecd/common/abstact_base/base_form_controller.dart';
import 'package:ecd/common/abstact_base/form_content.dart';
import 'package:ecd/common/popups/popup_service.dart';
import 'package:ecd/utils/services/api_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CreateParentingMemberController extends BaseFormController {
  CreateParentingMemberController() {
    init();
  }

  @override
  String get docType => "Parenting Group Member";

  @override
  String get storageKey => "Parenting Group Member Form";
  @override
  Future<String> onSubmit(Map<String, dynamic> fieldValues) async {
    try {
      final values = fieldValues.map(
          (key, value) => MapEntry(key, value is Rx ? value.value : value));
      for (String key in values.keys) {
        if (values[key] is FormValueView) {
          values[key] = (values[key] as FormValueView).getValue();
        }
      }
      values['phone_number'] =
          "+251${values['phone_number'].toString().substring(1)}";
      debugPrint("Create member submitting values : $values");
      final res = await ApiService().post("/resource/$docType", data: values);
      await PopupService.showSuccess(
        title: "Success",
        message: "Parenting Group Member created successfully",
      );
      return "success";
    } catch (e) {
      debugPrint.printError(info: "$e");
      rethrow;
    } finally {}
  }

  @override
  void populateTabs(int index, dynamic fieldValues) {
    // No additional tabs to populate for Parenting Group
    return;
  }
}
