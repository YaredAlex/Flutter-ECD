import 'package:ecd/common/layout/attendance_layout.dart';
import 'package:ecd/features/parenting_sessions/sessions/model/session_model.dart';
import 'package:ecd/features/shg_management/meeting_minute/controller/add_shg_meeting_ctrl.dart';
import 'package:ecd/features/shg_management/meeting_minute/controller/edit_shg_meeting.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AddSHGMeeting extends StatelessWidget {
  final SHGMeetingEdit? meetingEdit;
  const AddSHGMeeting({super.key, this.meetingEdit});

  @override
  Widget build(BuildContext context) {
    final ctrl = Get.put(AddSHGMeetingController(meetingEdit: meetingEdit));
    return AttendanceLayout<ParentingSessionModel>(
      formTitle: "Add SHG Meeting",
      attendanceContentController: ctrl,
    );
  }
}
