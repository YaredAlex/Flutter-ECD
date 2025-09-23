import 'package:ecd/common/abstact_base/base_form_controller.dart';
import 'package:ecd/common/abstact_base/form_content.dart';
import 'package:ecd/common/popups/popup_service.dart';
import 'package:ecd/features/parenting_sessions/parenting_groups/controller/edit_parenting_groups.dart';
import 'package:ecd/utils/services/api_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CreateParentingGroupController extends BaseFormController {
  ParentingGroupEdit? parentingGroupEdit;
  CreateParentingGroupController({this.parentingGroupEdit}) {
    baseEdit = parentingGroupEdit;
    init();
  }

  @override
  String get docType => "Parenting Group";

  @override
  String get storageKey => "Parenting Group Form";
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
      debugPrint("Create Parenging group submitting values : $values");

      final res = await ApiService().post("/resource/$docType", data: values);
      await PopupService.showSuccess(
        title: "Success",
        message: "Parenting Group created successfully",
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
