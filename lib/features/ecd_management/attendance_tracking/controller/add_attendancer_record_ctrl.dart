import 'package:ecd/common/abstact_base/form_content.dart';
import 'package:ecd/common/layout/attendance_layout.dart';
import 'package:ecd/common/popups/popup_service.dart';
import 'package:ecd/features/ecd_management/attendance_tracking/controller/edit_attendance.dart';
import 'package:ecd/features/ecd_management/attendance_tracking/model/attendance_model.dart';
import 'package:ecd/features/ecd_management/attendance_tracking/model/child_attendance_form_view.dart';
import 'package:ecd/utils/mixin_consumer/base_attendance_controller.dart';
import 'package:ecd/utils/services/api_service.dart';
import 'package:ecd/utils/snackbar/api_error.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AttendanceRecordController
    extends BaseAttendanceController<ChildAttendanceModel> {
  final AttendanceEdit? attendanceEdit;
  AttendanceRecordController({
    this.attendanceEdit,
  }) {
    baseEdit = attendanceEdit;
    init();
  }

  @override
  String get docType => "Attendance Tracking";

  @override
  String get storageKey => "Attendancer Tracking Form";
  @override
  Future<String> onSubmit(Map<String, dynamic> fieldValues) async {
    try {
      Map<String, dynamic> values = fieldValues.map(
          (key, value) => MapEntry(key, value is Rx ? value.value : value));

      for (String key in values.keys) {
        if (values[key] is FormValueView) {
          values[key] = (values[key] as FormValueView).getValue();
        }
      }
      debugPrint("attendance $values");
      final res;
      if (attendanceEdit == null) {
        res = await ApiService().post("/resource/$docType", data: values);
      } else {
        res = await ApiService()
            .put("/resource/$docType/${attendanceEdit!.getId}", data: values);
      }
      await PopupService.showSuccess(
        title: "Saved",
        message: "Attendance saved success",
      );
      return "success";
    } catch (e) {
      debugPrint.printError(info: "$e");
      rethrow;
    } finally {}
  }

  Future<void> refreshList() async {}

  @override
  Future<List<ChildAttendanceModel>> populateData(
      RxMap<String, dynamic> fieldValues, int index) async {
    List<ChildAttendanceModel> childrenModel = [];
    if (fieldValues.containsKey("ecd_center")) {
      isLoading.value = true;
      try {
        if (attendanceEdit == null) {
          Map<String, dynamic> res =
              await ApiService().get("/resource/Child Profile", params: {
            "fields": '["*"]',
            "filters": '[["center_name","=","${fieldValues["ecd_center"]}"]]',
            "limit_page_length": '100'
          });
          // debugPrint("fetch result is $res");
          List<dynamic> children = res['data'];

          childrenModel = children
              .map((json) => ChildAttendanceModel.fromJson(json))
              .toList();
          for (var element in childrenModel) {
            checkedItem[element.id] = false;
          }
        }

        final childrenTab = [
          ChildrenAttendanceFormView(fname: 'child', items: childrenModel)
        ];
        setTabsVal(index: index, val: childrenTab);
      } catch (e) {
        debugPrint("Error fetching children: $e");
        isLoading.value = false;
        showApiError(e);
      } finally {
        isLoading.value = false;
      }
    }
    return childrenModel;
  }

  @override
  void populateTabs(int index, dynamic fieldValues) {
    if (index == 1) populateData(fieldValues, index);
    return;
  }

  @override
  getId(ChildAttendanceModel item) {
    return item.id;
  }

  @override
  Widget buildAttendanceHeader() {
    return RecordInfo(
      date: "",
      title: "ECD Center Attendance",
      submittedBy: "Guest",
    );
  }
}
