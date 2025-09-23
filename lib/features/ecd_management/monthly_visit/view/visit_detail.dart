import 'package:ecd/common/layout/detail_layout.dart';
import 'package:ecd/features/ecd_management/monthly_visit/controller/edit_monthly_visit.dart';
import 'package:ecd/features/ecd_management/monthly_visit/controller/visit_detail_controller.dart';
import 'package:ecd/features/ecd_management/monthly_visit/model/visit_list_model.dart';
import 'package:ecd/features/ecd_management/monthly_visit/view/add_monthly_visit.dart';
import 'package:ecd/features/ecd_management/monthly_visit/view/grouped_question.dart';
import 'package:ecd/utils/device/device_util.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class VisitDetail extends StatelessWidget {
  final VisitModel visit;
  final Function(VisitModel) onEditVisit;
  final Function(VisitModel) onDeleteVisit;
  VisitDetail(
      {required this.visit,
      required this.onEditVisit,
      required this.onDeleteVisit});

  @override
  Widget build(BuildContext context) {
    const itemGap = 16.0;
    final detailController = Get.put(VisitDetailController(visitModel: visit));
    return DetailViewLayout(
      titleIcon: Iconsax.task_square,
      title: visit.centerName,
      calender: DeviceUtils.dateFormat(visit.visitDate ?? DateTime.now()),
      submittedBy: visit.recordedBy,
      onDelete: () {},
      onEdit: () {
        Get.to(() => AddMonthlyVisit(
              visitEdit: MonthlyVisitEdit.fromModel(visit),
            ));
      },
      content: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            //Title
            Text(
              "Visit",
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

              return GroupedQuestions(questions: detailController.data);
            })
          ],
        ),
      ),
    );
  }
}
