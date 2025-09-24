import 'package:ecd/common/abstact_base/form_content.dart';
import 'package:ecd/common/layout/attendance_layout.dart';
import 'package:ecd/common/popups/popup_service.dart';
import 'package:ecd/features/parenting_sessions/sessions/controller/edit_session.dart';
import 'package:ecd/features/parenting_sessions/sessions/model/participant_form_view.dart';
import 'package:ecd/features/parenting_sessions/sessions/model/session_model.dart';
import 'package:ecd/utils/mixin_consumer/base_attendance_controller.dart';
import 'package:ecd/utils/services/api_service.dart';
import 'package:ecd/utils/snackbar/api_error.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SessionRecordController
    extends BaseAttendanceController<ParticipantModel> {
  final SessionEdit? sessionEdit;
  SessionRecordController({
    this.sessionEdit,
  }) {
    baseEdit = sessionEdit;
    init();
  }

  @override
  String get docType => "Parenting Sessions";

  @override
  String get storageKey => "Parenting Sessions Form";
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
      debugPrint("session $values");
      final res;
      if (baseEdit == null) {
        res = await ApiService().post("/resource/$docType", data: values);
      } else {
        res = await ApiService()
            .put("/resource/$docType/${baseEdit!.getId}", data: values);
      }
      await PopupService.showSuccess(
        title: "Saved",
        message: "Session saved success",
      );
      return "success";
    } catch (e) {
      debugPrint.printError(info: "$e");
      rethrow;
    } finally {}
  }

  Future<void> refreshList() async {}

  @override
  Future<List<ParticipantModel>> populateData(
      RxMap<String, dynamic> fieldValues, int index) async {
    List<ParticipantModel> participantModel = [];
    if (fieldValues.containsKey("parenting_group")) {
      isLoading.value = true;
      try {
        if (baseEdit == null) {
          Map<String, dynamic> res = await ApiService()
              .get("/resource/Parenting Group Member", params: {
            "fields": '["*"]',
            "filters":
                '[["parenting_group","=","${fieldValues["parenting_group"]}"]]',
            "limit_page_length": '100'
          });
          // debugPrint("fetch result is $res");
          List<dynamic> participant = res['data'];

          participantModel = participant
              .map((json) => ParticipantModel.fromJson(json))
              .toList();
          for (var element in participantModel) {
            checkedItem[element.id] = false;
          }
        }

        final participantTab = [
          ParticipantFormview(fname: 'participants', items: participantModel)
        ];
        setTabsVal(index: index, val: participantTab);
      } catch (e) {
        debugPrint("Error fetching participant: $e");
        isLoading.value = false;
        showApiError(e);
      } finally {
        isLoading.value = false;
      }
    }
    return participantModel;
  }

  @override
  void populateTabs(int index, dynamic fieldValues) {
    if (index == 1) populateData(fieldValues, index);
    return;
  }

  @override
  getId(ParticipantModel item) {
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
