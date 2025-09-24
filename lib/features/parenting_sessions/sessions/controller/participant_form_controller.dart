import 'package:ecd/features/parenting_sessions/sessions/model/session_model.dart';
import 'package:ecd/features/parenting_sessions/sessions/view/participant_card.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ParticipantFormController extends GetxController {
  final checkedParticipant = <String, bool>{}.obs;
  var data = <ParticipantModel>[].obs;
  RxBool isSelectAll = false.obs;
  ParticipantFormController({required List<ParticipantModel> items}) {
    data.value = items;
  }
  void toggleCheck(String childId) {
    checkedParticipant[childId] = !(checkedParticipant[childId] ?? false);
    data.value = data.map((e) {
      if (e.id == childId) {
        return e.copyWith(
          attendance: checkedParticipant[childId]! ? "Present" : "Absent",
        );
      }
      return e;
    }).toList();
  }

  bool isChecked(String childId) {
    return checkedParticipant[childId] ?? false;
  }

  List<String> get selectedChildren => checkedParticipant.entries
      .where((e) => e.value)
      .map((e) => e.key)
      .toList();

  Widget buildAttendanceCard(ParticipantModel item) {
    return ParticipantAttendanceCard(
      participant: item,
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
      checkedParticipant[child.id] = isSelected;
    }
    // Update the data list with new statuses
    data.value = data.map((e) {
      return e.copyWith(
        attendance: isSelected! ? "Present" : "Absent",
      );
    }).toList();
  }
}
