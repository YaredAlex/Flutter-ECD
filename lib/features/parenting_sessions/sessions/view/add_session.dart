import 'package:ecd/common/layout/attendance_layout.dart';
import 'package:ecd/features/parenting_sessions/sessions/controller/add_session_ctrl.dart';
import 'package:ecd/features/parenting_sessions/sessions/controller/edit_session.dart';
import 'package:ecd/features/parenting_sessions/sessions/model/session_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AddSessionRecord extends StatelessWidget {
  final SessionEdit? sessionEdit;
  const AddSessionRecord({super.key, this.sessionEdit});

  @override
  Widget build(BuildContext context) {
    final ctrl = Get.put(SessionRecordController(sessionEdit: sessionEdit));
    return AttendanceLayout<ParentingSessionModel>(
      formTitle: "Add Session Record",
      attendanceContentController: ctrl,
    );
  }
}
