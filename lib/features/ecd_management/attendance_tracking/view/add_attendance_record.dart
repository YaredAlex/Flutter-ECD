import 'package:ecd/common/layout/attendance_layout.dart';
import 'package:ecd/features/ecd_management/attendance_tracking/controller/attendancer_record_controller.dart';
import 'package:ecd/features/ecd_management/attendance_tracking/model/attendace_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AddAttendanceRecord extends StatelessWidget {
  const AddAttendanceRecord({super.key});

  @override
  Widget build(BuildContext context) {
    final ctrl = Get.put(AttendanceRecordController());
    return AttendanceLayout<ChildAttendanceModel>(
      formTitle: "Add Attendance Record",
      attendanceContentController: ctrl,
    );
  }
}
