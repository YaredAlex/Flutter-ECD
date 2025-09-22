import 'package:ecd/common/layout/attendance_layout.dart';
import 'package:ecd/features/ecd_management/attendance_tracking/controller/attendance_edit.dart';
import 'package:ecd/features/ecd_management/attendance_tracking/controller/attendancer_record_controller.dart';
import 'package:ecd/features/ecd_management/attendance_tracking/model/attendance_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AddAttendanceRecord extends StatelessWidget {
  final AttendanceEdit? attendanceEdit;
  const AddAttendanceRecord({super.key, this.attendanceEdit});

  @override
  Widget build(BuildContext context) {
    final ctrl =
        Get.put(AttendanceRecordController(attendanceEdit: attendanceEdit));
    return AttendanceLayout<ChildAttendanceModel>(
      formTitle: "Add Attendance Record",
      attendanceContentController: ctrl,
    );
  }
}
