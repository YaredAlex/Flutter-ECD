import 'package:ecd/common/abstact_base/base_form_controller.dart';
import 'package:ecd/common/abstact_base/form_content.dart';
import 'package:ecd/common/form/view/photo_form.dart';
import 'package:ecd/utils/parser/field.dart';
import 'package:ecd/utils/services/api_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CreateCenterController extends BaseFormController {
  CreateCenterController() {
    init();
  }

  @override
  String get docType => "ECD Center";

  @override
  String get storageKey => "ECD Center Form";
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
      debugPrint("Create center Submitting values : $values");
      final res = await ApiService().post("/resource/$docType", data: values);
      return "success";
    } catch (e) {
      debugPrint.printError(info: "$e");
      rethrow;
    } finally {}
  }

  fetchPhotoForm(RxMap<String, dynamic> fieldValues, int index) async {
    List<dynamic> photoTab = [];
    // tabs[index] is List<Field> and we need to get the fieldname of the first Field
    String fieldName =
        tabs[index].isNotEmpty ? (tabs[index][0] as Field).fieldname : "photos";
    photoTab = [
      PhotoForm(
        fname: fieldName,
        initialImages: [],
      )
    ];

    if (photoTab.isNotEmpty) {
      setTabsVal(index: index, val: photoTab);
    }
  }

  @override
  void populateTabs(int index, RxMap<String, dynamic> fieldValues) {
    if (index == 1) fetchPhotoForm(fieldValues, index);
    return;
  }
}
