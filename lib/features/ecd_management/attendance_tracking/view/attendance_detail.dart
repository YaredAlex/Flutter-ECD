import 'package:ecd/common/layout/detail_layout.dart';
import 'package:ecd/features/ecd_management/attendance_tracking/controller/attendance_detail_controller.dart';
import 'package:ecd/features/ecd_management/attendance_tracking/controller/attendance_edit.dart';
import 'package:ecd/features/ecd_management/attendance_tracking/model/attendance_model.dart';
import 'package:ecd/features/ecd_management/attendance_tracking/view/add_attendance_record.dart';
import 'package:ecd/features/ecd_management/attendance_tracking/view/child_attendance_card.dart';
import 'package:ecd/utils/device/device_util.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class AttendanceDetail extends StatelessWidget {
  final AttendanceModel attendance;
  final Function(AttendanceModel) onEditAttendance;
  final Function(AttendanceModel) onDeleteAttendance;
  AttendanceDetail(
      {required this.attendance,
      required this.onEditAttendance,
      required this.onDeleteAttendance});

  @override
  Widget build(BuildContext context) {
    const itemGap = 16.0;
    final detailController =
        Get.put(AttendanceDetailController(attendanceModel: attendance));
    return DetailViewLayout(
      titleIcon: Iconsax.task_square,
      title: attendance.ecdCenter,
      calender: DeviceUtils.dateFormat(attendance.date),
      submittedBy: attendance.submittedBy,
      onDelete: () {},
      onEdit: () {
        Get.to(() => AddAttendanceRecord(
              attendanceEdit: AttendanceEdit.fromModel(attendance),
            ));
      },
      content: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            //Title
            Text(
              "Children List",
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(
              height: 16,
            ),
            // List of children
            Obx(() {
              if (detailController.isLoading.value) {
                return const Center(
                  child: CircularProgressIndicator(),
                );
              }
              if (detailController.data.isEmpty) {
                return const Center(
                  child: Text("No children data available."),
                );
              }
              return ListView.separated(
                  physics: const NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                  itemCount: detailController.data.length,
                  separatorBuilder: (context, index) =>
                      const SizedBox(height: itemGap),
                  itemBuilder: (context, index) {
                    final child = detailController.data[index];
                    return ChildAttendanceCard(
                      child: child,
                      checkable: false,
                    );
                  });
            })
          ],
        ),
      ),
    );
  }
}
