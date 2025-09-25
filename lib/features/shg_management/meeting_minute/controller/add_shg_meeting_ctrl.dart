import 'package:ecd/common/abstact_base/form_content.dart';
import 'package:ecd/common/layout/attendance_layout.dart';
import 'package:ecd/common/popups/popup_service.dart';
import 'package:ecd/features/shg_management/meeting_minute/controller/edit_shg_meeting.dart';
import 'package:ecd/features/shg_management/meeting_minute/model/meeting_form_view.dart';
import 'package:ecd/features/shg_management/meeting_minute/model/shg_meeting_model.dart';
import 'package:ecd/utils/mixin_consumer/base_attendance_controller.dart';
import 'package:ecd/utils/services/api_service.dart';
import 'package:ecd/utils/snackbar/api_error.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AddSHGMeetingController
    extends BaseAttendanceController<SHGAttendanceModel> {
  final SHGMeetingEdit? meetingEdit;
  AddSHGMeetingController({
    this.meetingEdit,
  }) {
    baseEdit = meetingEdit;
    init();
  }

  @override
  String get docType => "SHG Weekly Meeting";

  @override
  String get storageKey => "SHG Weekly Meeting Form";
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
      debugPrint("meeting $values");
      final res;
      if (baseEdit == null) {
        res = await ApiService().post("/resource/$docType", data: values);
      } else {
        res = await ApiService()
            .put("/resource/$docType/${baseEdit!.getId}", data: values);
      }
      await PopupService.showSuccess(
        title: "Saved",
        message: "Meeting saved success",
      );
      return "success";
    } catch (e) {
      debugPrint.printError(info: "$e");
      rethrow;
    } finally {}
  }

  Future<void> refreshList() async {}

  @override
  Future<List<SHGAttendanceModel>> populateData(
      RxMap<String, dynamic> fieldValues, int index) async {
    List<SHGAttendanceModel> shgAttendanceModel = [];
    if (fieldValues.containsKey("shg")) {
      isLoading.value = true;
      try {
        if (baseEdit == null) {
          Map<String, dynamic> res =
              await ApiService().get("/resource/SHG Members", params: {
            "fields": '["*"]',
            "filters": '[["shg","=","${fieldValues["shg"]}"]]',
            "limit_page_length": '100'
          });
          debugPrint("fetch result is $res");
          List<dynamic> participant = res['data'];

          shgAttendanceModel = participant
              .map((json) => SHGAttendanceModel.fromJson(json))
              .toList();
          for (var element in shgAttendanceModel) {
            checkedItem[element.id] = false;
          }
        }

        final participantTab = [
          MeetingFormView(fname: 'attendance', items: shgAttendanceModel)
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
    return shgAttendanceModel;
  }

  @override
  void populateTabs(int index, dynamic fieldValues) {
    if (index == 1) populateData(fieldValues, index);
    return;
  }

  @override
  getId(SHGAttendanceModel item) {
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
