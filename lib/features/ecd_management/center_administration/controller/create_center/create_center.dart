import 'package:ecd/common/form/controller/base_form_controller.dart';
import 'package:ecd/utils/services/api_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CreateCenterController extends BaseFormController {
  CreateCenterController() {
    init("ECD Center");
  }

  @override
  String get docType => "ECD Center";

  @override
  String get storageKey => "ECD Center Form";
  @override
  Future<String> onSubmit(RxMap<String, dynamic> fieldValues) async {
    try {
      final values = fieldValues.map(
          (key, value) => MapEntry(key, value is Rx ? value.value : value));
      final res = await ApiService().post("/resource/$docType", data: values);
      return "success";
    } catch (e) {
      debugPrint.printError(info: "$e");
      rethrow;
    } finally {}
  }
}
