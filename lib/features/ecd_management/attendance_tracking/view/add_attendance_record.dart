import 'package:ecd/common/app_bar/app_bar.dart';
import 'package:ecd/features/ecd_management/attendance_tracking/controller/attendancer_record_controller.dart';
import 'package:ecd/features/ecd_management/attendance_tracking/view/child_attendance_card.dart';
import 'package:ecd/utils/device/colors.dart';
import 'package:ecd/utils/device/device_util.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class AddAttendanceRecord extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final ctrl = Get.put(AttendanceRecordController());
    return Scaffold(
      backgroundColor: CColors.backgroudPrimary,
      appBar: CAppBar(
        systemOverlayStyle: const SystemUiOverlayStyle(
          statusBarIconBrightness: Brightness.light,
        ),
        showLeading: true,
        iconTheme: const IconThemeData(color: Colors.white),
        actionsIconTheme: const IconThemeData(color: Colors.white),
        height: 40,
        backgroundColor: CColors.primary,
        title: "New Attendance Record",
        titleTextStyle: Theme.of(context)
            .textTheme
            .headlineSmall
            ?.copyWith(color: Colors.white),
        actions: [
          IconButton(
            visualDensity: VisualDensity.compact,
            padding: const EdgeInsets.all(8),
            icon: const Icon(
              Iconsax.menu_1,
              size: 24,
            ),
            onPressed: () {
              debugPrint("Form layout");
            },
          )
        ],
      ),
      body: Obx(() {
        if (ctrl.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        ctrl.initForm();
        return Column(
          children: [
            // subheader
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: const BoxDecoration(color: Colors.white),
              child: RecordInfo(
                date: "",
                title: "",
                submitedBy: "",
              ),
            ),

            // PageView with controller
            Expanded(
              child: RefreshIndicator(
                onRefresh: ctrl.refreshList,
                child: Obx(() {
                  if (ctrl.isLoading.value) {
                    return const Center(
                      child: CircularProgressIndicator(),
                    );
                  }
                  return ListView.separated(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    itemCount: ctrl.data.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 12),
                    itemBuilder: (context, idx) {
                      final child = ctrl.data[idx];

                      return ChildAttendanceCard(child: child, checkable: true);
                    },
                  );
                }),
              ),
            ),

            // Bottom Action

            Container(
              padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
              decoration: const BoxDecoration(color: Colors.white),
              child: SizedBox(
                width: double.infinity,
                child: SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {},
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text("Save Attendance Record"),
                        SizedBox(
                          width: 4,
                        ),
                        Icon(Iconsax.add)
                      ],
                    ),
                  ),
                ),
              ),
            )
          ],
        );
      }),
    );
  }
}

class RecordInfo extends StatelessWidget {
  final String title;
  final String date;
  final String submitedBy;
  RecordInfo(
      {required this.title, required this.date, required this.submitedBy});
  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration:
            const BoxDecoration(shape: BoxShape.circle, color: Colors.white),
        child: const Icon(
          Iconsax.task1,
          color: CColors.primary,
          size: 32,
        ),
      ),
      title: Text(
        title,
        style: Theme.of(context).textTheme.headlineMedium,
      ),
      subtitle: Column(
        children: [
          Row(children: [
            const Icon(
              Iconsax.calendar,
              size: 16,
              color: CColors.primary200,
            ),
            Text(date)
          ]),
          Row(children: [
            const Icon(
              Iconsax.user,
              size: 16,
              color: CColors.primary200,
            ),
            SizedBox(
              width: DeviceUtils.getWidth(context) * 0.6,
              child: Text(
                "Submited by $submitedBy",
                softWrap: true,
              ),
            )
          ]),
        ],
      ),
    );
  }
}
