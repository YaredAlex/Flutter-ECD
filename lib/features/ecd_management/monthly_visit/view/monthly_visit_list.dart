import 'package:ecd/common/layout/list_view_layout.dart';
import 'package:ecd/features/ecd_management/monthly_visit/controller/visit_list_controller.dart';
import 'package:ecd/features/ecd_management/monthly_visit/view/add_monthly_visit.dart';
import 'package:ecd/features/ecd_management/monthly_visit/view/monthly_visit_card.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MonthlyVisit extends StatelessWidget {
  MonthlyVisit({super.key});

  @override
  Widget build(BuildContext context) {
    VisitListController visitListController = Get.put(VisitListController());
    return ListContentLayout(
      title: "Monthly Visit",
      tag: "Monthly Visit List",
      createBtnText: "Add New Monthly Visit",
      onSearch: visitListController.onSearch,
      showFilter: visitListController.showFilter,
      showSort: visitListController.showSort,
      onCreateNew: () => Get.to(() => AddMonthlyVisit()),
      content: Expanded(
        child: RefreshIndicator(
          onRefresh: visitListController.refresh,
          child: Obx(() {
            if (visitListController.isLoading.value) {
              return const Center(
                child: CircularProgressIndicator(),
              );
            }
            return ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              itemCount: visitListController.data.length,
              separatorBuilder: (_, __) => const SizedBox(height: 12),
              itemBuilder: (context, idx) {
                final attendance = visitListController.data[idx];

                return VisitListCard(
                  visit: attendance,
                  onDelete: visitListController.deleteData,
                );
              },
            );
          }),
        ),
      ),
    );
  }
}
