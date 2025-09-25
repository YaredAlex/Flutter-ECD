import 'package:ecd/common/layout/list_view_layout.dart';
import 'package:ecd/features/shg_management/member/view/add_shg_member.dart';
import 'package:ecd/features/shg_management/monthly_financial/controller/monthly_financial_list_ctrl.dart';
import 'package:ecd/features/shg_management/monthly_financial/view/monthly_financial_list_card.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MonthlyFinancialList extends StatelessWidget {
  MonthlyFinancialList({super.key});

  @override
  Widget build(BuildContext context) {
    MonthlyFinancialListController financialController =
        Get.put(MonthlyFinancialListController());
    return ListContentLayout(
      title: "SHG Monthly Financial",
      tag: "SHG Monthly Financial List",
      createBtnText: "Add New Monthly Financial",
      onSearch: financialController.onSearch,
      showFilter: financialController.showFilter,
      showSort: financialController.showSort,
      onCreateNew: () => Get.to(() => AddSHGMember()),
      content: Expanded(
        child: RefreshIndicator(
          onRefresh: financialController.refresh,
          child: Obx(() {
            if (financialController.isLoading.value) {
              return const Center(
                child: CircularProgressIndicator(),
              );
            }
            return ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              itemCount: financialController.data.length,
              separatorBuilder: (_, __) => const SizedBox(height: 12),
              itemBuilder: (context, idx) {
                final model = financialController.data[idx];
                // final active = item.status == "Active" ? true : false;

                return MonthlyFinancialCard(
                  model: model,
                  // active: active,
                  onDelete: financialController.deleteData,
                );
              },
            );
          }),
        ),
      ),
    );
  }
}
