import 'package:ecd/features/ecd_management/attendance_tracking/model/attendance_model.dart';
import 'package:ecd/features/ecd_management/attendance_tracking/view/child_attendance_card.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ChildrenAttendanceFormController extends GetxController {
  final checkedChildren = <String, bool>{}.obs;
  var data = <ChildAttendanceModel>[].obs;
  RxBool isSelectAll = false.obs;
  ChildrenAttendanceFormController(
      {required List<ChildAttendanceModel> items}) {
    data.value = items;
  }
  void toggleCheck(String childId) {
    checkedChildren[childId] = !(checkedChildren[childId] ?? false);
    data.value = data.map((e) {
      if (e.id == childId) {
        return e.copyWith(
          status: checkedChildren[childId]! ? "Present" : "Absent",
        );
      }
      return e;
    }).toList();
  }

  bool isChecked(String childId) {
    return checkedChildren[childId] ?? false;
  }

  List<String> get selectedChildren =>
      checkedChildren.entries.where((e) => e.value).map((e) => e.key).toList();

  Widget buildAttendanceCard(ChildAttendanceModel item) {
    return ChildAttendanceCard(
      child: item,
      checkable: true,
      isChecked: (isChecked(item.id)),
      toggleCheck: toggleCheck,
    );
  }

  void toggleAll(bool? isSelected) {
    // Update the checkedItem map
    isSelectAll.value = isSelected ?? false;
    isSelected = isSelected ?? false;
    for (var child in data) {
      checkedChildren[child.id] = isSelected;
    }
    // Update the data list with new statuses
    data.value = data.map((e) {
      return e.copyWith(
        status: isSelected! ? "Present" : "Absent",
      );
    }).toList();
  }
}
