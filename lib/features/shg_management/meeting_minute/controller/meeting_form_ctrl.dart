import 'package:ecd/features/shg_management/meeting_minute/model/shg_meeting_model.dart';
import 'package:ecd/features/shg_management/meeting_minute/view/meeting_card.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MeetingFormController extends GetxController {
  final checkedParticipant = <String, bool>{}.obs;
  var data = <SHGAttendanceModel>[].obs;
  RxBool isSelectAll = false.obs;
  MeetingFormController({required List<SHGAttendanceModel> items}) {
    data.value = items;
  }
  void toggleCheck(String participantId) {
    checkedParticipant[participantId] =
        !(checkedParticipant[participantId] ?? false);
    data.value = data.map((e) {
      if (e.id == participantId) {
        return e.copyWith(
          attendanceStatus:
              checkedParticipant[participantId]! ? "Present" : "Absent",
        );
      }
      return e;
    }).toList();
  }

  bool isChecked(String participantId) {
    return checkedParticipant[participantId] ?? false;
  }

  List<String> get selectedParticipant => checkedParticipant.entries
      .where((e) => e.value)
      .map((e) => e.key)
      .toList();

  Widget buildAttendanceCard(SHGAttendanceModel item) {
    return MeetingAttendanceCard(
      participant: item,
      checkable: true,
      isChecked: (isChecked(item.id)),
      toggleCheck: toggleCheck,
    );
  }

  void toggleAll(bool? isSelected) {
    isSelectAll.value = isSelected ?? false;
    isSelected = isSelected ?? false;
    for (var child in data) {
      checkedParticipant[child.id] = isSelected;
    }
    data.value = data.map((e) {
      return e.copyWith(
        attendanceStatus: isSelected! ? "Present" : "Absent",
      );
    }).toList();
  }
}
