import 'package:ecd/common/layout/attendance_layout.dart';
import 'package:ecd/features/ecd_management/attendance_tracking/controller/attendancer_record_controller.dart';
import 'package:ecd/features/ecd_management/attendance_tracking/model/attendace_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AddAttendanceRecord extends StatelessWidget {
  final AttendanceModel? initialValues;
  const AddAttendanceRecord({super.key, this.initialValues});

  @override
  Widget build(BuildContext context) {
    final ctrl =
        Get.put(AttendanceRecordController(initialValues: initialValues));
    return AttendanceLayout<ChildAttendanceModel>(
      formTitle: "Add Attendance Record",
      attendanceContentController: ctrl,
    );
  }
}
