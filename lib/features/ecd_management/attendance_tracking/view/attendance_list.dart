import 'package:ecd/common/layout/list_view_layout.dart';
import 'package:ecd/features/ecd_management/attendance_tracking/controller/attendace_list_controller.dart';
import 'package:ecd/features/ecd_management/attendance_tracking/view/add_attendance_record.dart';
import 'package:ecd/features/ecd_management/attendance_tracking/view/attendance_list_card.dart';
import 'package:ecd/features/ecd_management/center_administration/view/create_center/create_center.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AttendancesList extends StatelessWidget {
  AttendancesList({super.key});

  @override
  Widget build(BuildContext context) {
    AttendancesListController attendanceListController =
        Get.put(AttendancesListController());
    return ListContentLayout(
      title: "Attendance",
      tag: "Attendance List",
      createBtnText: "Add New Attendance",
      onSearch: attendanceListController.onSearch,
      showFilter: attendanceListController.showFilter,
      showSort: attendanceListController.showSort,
      onCreateNew: () => Get.to(AddAttendanceRecord()),
      content: Expanded(
        child: RefreshIndicator(
          onRefresh: attendanceListController.refresh,
          child: Obx(() {
            if (attendanceListController.isLoading.value) {
              return const Center(
                child: CircularProgressIndicator(),
              );
            }
            return ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              itemCount: attendanceListController.data.length,
              separatorBuilder: (_, __) => const SizedBox(height: 12),
              itemBuilder: (context, idx) {
                final attendance = attendanceListController.data[idx];

                return AttendanceListCard(
                  attendance: attendance,
                  onDelete: attendanceListController.deleteData,
                );
              },
            );
          }),
        ),
      ),
    );
  }
}
