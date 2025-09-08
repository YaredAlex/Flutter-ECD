import 'package:ecd/common/form/controller/base_form_controller.dart';
import 'package:ecd/features/ecd_management/attendance_tracking/model/attendace_model.dart';
import 'package:ecd/utils/services/api_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AttendanceRecordController extends BaseFormController {
  AttendanceRecordController() {
    init("Attendancer Tracker");
  }

  var data = <ChildAttendanceModel>[].obs;

  @override
  String get docType => "Attendance Tracker";

  @override
  String get storageKey => "Attendancer Tracker Form";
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

  void initForm() {}

  Future<void> refreshList() async {}
}
