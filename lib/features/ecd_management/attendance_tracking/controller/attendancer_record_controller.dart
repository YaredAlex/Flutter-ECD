import 'package:ecd/common/layout/attendance_layout.dart';
import 'package:ecd/features/ecd_management/attendance_tracking/model/attendace_model.dart';
import 'package:ecd/features/ecd_management/attendance_tracking/view/child_attendance_card.dart';
import 'package:ecd/utils/mixin_consumer/base_attendance_controller.dart';
import 'package:ecd/utils/services/api_service.dart';
import 'package:ecd/utils/snackbar/api_error.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AttendanceRecordController
    extends BaseAttendanceController<ChildAttendanceModel> {
  final AttendanceModel? initialValues;
  AttendanceRecordController({
    this.initialValues,
  }) {
    init();
  }

  @override
  var data = <ChildAttendanceModel>[].obs;

  @override
  String get docType => "Attendance Tracking";

  @override
  String get storageKey => "Attendancer Tracking Form";
  @override
  Future<String> onSubmit(Map<String, dynamic> fieldValues) async {
    try {
      Map<String, dynamic> values = fieldValues.map(
          (key, value) => MapEntry(key, value is Rx ? value.value : value));
      debugPrint("values $values");
      List<Map<String, dynamic>> attendance = data.map((e) {
        return e.toJson();
      }).toList();
      values['child'] = attendance;
      // debugPrint("attendance $values");
      final res = await ApiService().post("/resource/$docType", data: values);
      return "success";
    } catch (e) {
      debugPrint.printError(info: "$e");
      rethrow;
    } finally {}
  }

  Future<void> refreshList() async {}

  @override
  Future<List<ChildAttendanceModel>> populateData(
      RxMap<String, dynamic> fieldValues) async {
    if (fieldValues.containsKey("ecd_center")) {
      isLoading.value = true;
      try {
        Map<String, dynamic> res =
            await ApiService().get("/resource/Child Profile", params: {
          "fields": '["*"]',
          "filters": '[["center_name","=","${fieldValues["ecd_center"]}"]]',
          "limit_page_length": '100'
        });
        // debugPrint("fetch result is $res");
        List<dynamic> children = res['data'];

        List<ChildAttendanceModel> childrenModel = children
            .map((json) => ChildAttendanceModel.fromJson(json))
            .toList();

        for (var element in childrenModel) {
          checkedItem[element.id] = false;
        }
        data.value = childrenModel;
      } catch (e) {
        debugPrint("Error fetching children: $e");
        isLoading.value = false;
        showApiError(e);
      } finally {
        isLoading.value = false;
      }
    }
    return data;
  }

  @override
  Widget buildAttendanceCard(ChildAttendanceModel item) {
    return ChildAttendanceCard(
      child: item,
      checkable: true,
      isChecked: (isChecked(item.id)),
      toggleCheck: toggleCheck,
    );
  }

  @override
  getId(ChildAttendanceModel item) {
    return item.id;
  }

  @override
  void toggleCheck(String id) {
    checkedItem[id] = !(checkedItem[id] ?? false);
    data.value = data.map((e) {
      if (e.id == id) {
        return e.copyWith(
            status: checkedItem[id] ?? false ? "Present" : "Absent");
      }
      return e;
    }).toList();
  }

  @override
  Widget buildAttendanceHeader() {
    return RecordInfo(
      date: "",
      title: "ECD Center Attendance",
      submittedBy: "Guest",
    );
  }

  @override
  void toggleAll(bool? isSelected) {
    // Update the checkedItem map
    isSelectAll.value = isSelected ?? false;
    isSelected = isSelected ?? false;
    for (var child in data) {
      checkedItem[child.id] = isSelected;
    }

    // Update the data list with new statuses
    data.value = data.map((e) {
      return e.copyWith(
        status: isSelected! ? "Present" : "Absent",
      );
    }).toList();
  }
}
