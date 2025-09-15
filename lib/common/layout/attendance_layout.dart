import 'package:ecd/common/app_bar/app_bar.dart';
import 'package:ecd/common/layout/controller/attendance_layout_controller.dart';
import 'package:ecd/common/form/view/dynamic_attendace_form.dart';
import 'package:ecd/utils/device/colors.dart';
import 'package:ecd/utils/mixin_consumer/base_attendance_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class AttendanceLayout<T> extends StatelessWidget {
  AttendanceLayout(
      {super.key,
      required this.formTitle,
      required this.attendanceContentController});
  final String formTitle;
  final BaseAttendanceController attendanceContentController;

  @override
  Widget build(BuildContext context) {
    final ctrl = Get.put(AttendanceLayoutController(
        attendanceContentController: attendanceContentController));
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
        title: formTitle,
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
        return Column(
          children: [
            if (ctrl.current.value > 0)
              attendanceContentController.buildAttendanceHeader(),
            // PageView with controller
            Expanded(
              child: PageView.builder(
                controller: ctrl.pageController,
                itemCount: ctrl.stepTitles.length,
                physics: const NeverScrollableScrollPhysics(),
                onPageChanged: (i) => ctrl.current.value = i,
                itemBuilder: (context, index) {
                  debugPrint("index is $index");
                  return Obx(() {
                    if (attendanceContentController.isLoading.value) {
                      return const Center(child: CircularProgressIndicator());
                    }
                    return RefreshIndicator(
                      onRefresh: () =>
                          attendanceContentController.formRefresh(ctrl.current),
                      child: SingleChildScrollView(
                        physics: const AlwaysScrollableScrollPhysics(),
                        padding: const EdgeInsets.symmetric(horizontal: 16.0),
                        child: DynamicAttendanceForm(
                          formKey: ctrl.getFormKey(ctrl.stepTitles[index]),
                          controller: ctrl,
                          data: attendanceContentController.data,
                          fields: attendanceContentController.getField(index),
                        ),
                      ),
                    );
                  });
                },
              ),
            ),

            // Bottom Action
            if (ctrl.stepTitles.isNotEmpty)
              Container(
                padding:
                    const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
                decoration: const BoxDecoration(color: Colors.white),
                child: SizedBox(
                  width: double.infinity,
                  child: Obx(() => Actions(
                        isSubmitting: ctrl.isSubmitting.value,
                        ctrl: ctrl,
                        index: ctrl.current.value,
                      )),
                ),
              )
          ],
        );
      }),
    );
  }
}

class Actions extends StatelessWidget {
  final int index;
  final AttendanceLayoutController ctrl;
  final bool isSubmitting;
  const Actions(
      {super.key,
      required this.index,
      required this.ctrl,
      required this.isSubmitting});
  @override
  Widget build(BuildContext context) {
    if (index > 0) {
      return Row(
        children: [
          Expanded(
            child: Row(
              children: [
                const SizedBox(width: 16),
                Expanded(
                  child: OutlinedButton(
                    onPressed: isSubmitting ? null : () => ctrl.movePrev(),
                    style: ElevatedButton.styleFrom(
                        side: const BorderSide(color: CColors.primary)),
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Prev",
                          style: TextStyle(color: CColors.primary),
                        ),
                        SizedBox(
                          width: 8,
                        ),
                        Icon(
                          Iconsax.arrow_left,
                          color: CColors.primary,
                        )
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(
            width: 16,
          ),
          Expanded(
            child: ElevatedButton(
              onPressed: isSubmitting
                  ? null
                  : () {
                      index == ctrl.stepTitles.length - 1
                          ? ctrl.onSubmit()
                          : ctrl.moveNext();
                    },
              child: isSubmitting
                  ? const SizedBox(
                      height: 20,
                      width: 20,
                      child: CircularProgressIndicator(
                          strokeWidth: 2,
                          valueColor: AlwaysStoppedAnimation(Colors.white)),
                    )
                  : Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(index == ctrl.stepTitles.length - 1
                            ? "Submit"
                            : "Next"),
                        const SizedBox(
                          width: 8,
                        ),
                        const Icon(Iconsax.arrow_right_1)
                      ],
                    ),
            ),
          ),
        ],
      );
    }
    return Row(
      children: [
        Expanded(
          child: ElevatedButton(
            onPressed: () {
              ctrl.moveNext();
            },
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("Next"),
                SizedBox(
                  width: 8,
                ),
                Icon(Iconsax.arrow_right_1)
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class RecordInfo extends StatelessWidget {
  final String title;
  final String date;
  final String submittedBy;
  RecordInfo(
      {required this.title, required this.date, required this.submittedBy});
  @override
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Leading circle icon
          Container(
            padding: const EdgeInsets.all(10),
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white,
            ),
            child: const Icon(
              Iconsax.task,
              color: CColors.primary,
              size: 28,
            ),
          ),
          const SizedBox(width: 12),

          // Title & details
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Title
                Text(
                  title,
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
                const SizedBox(height: 6),

                // Date row
                Row(
                  children: [
                    const Icon(Iconsax.calendar,
                        size: 16, color: CColors.primary200),
                    const SizedBox(width: 4),
                    Text(
                      date,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
                const SizedBox(height: 6),

                // Submitted by row (wraps safely)
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(Iconsax.user,
                        size: 16, color: CColors.primary200),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        "Submitted by $submittedBy",
                        softWrap: true,
                        overflow: TextOverflow.fade,
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
