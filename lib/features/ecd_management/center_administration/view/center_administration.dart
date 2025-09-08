import 'package:ecd/common/layout/list_view_layout.dart';
import 'package:ecd/features/ecd_management/center_administration/controller/center_list/center_list_controller.dart';
import 'package:ecd/features/ecd_management/center_administration/view/center_list_card.dart';
import 'package:ecd/features/ecd_management/center_administration/view/create_center/create_center.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CenterAdministration extends StatelessWidget {
  CenterAdministration({super.key});

  @override
  Widget build(BuildContext context) {
    CenterListController centerListController = Get.put(CenterListController());
    return ListContentLayout(
      title: "ECD Center",
      tag: "ECD Center List",
      createBtnText: "Create New Center",
      onSearch: centerListController.onSearch,
      showFilter: centerListController.showFilter,
      showSort: centerListController.showSort,
      onCreateNew: () => Get.to(() => CreateCenter()),
      content: Expanded(
        child: RefreshIndicator(
          onRefresh: centerListController.refresh,
          child: Obx(() {
            if (centerListController.isLoading.value) {
              return const Center(
                child: CircularProgressIndicator(),
              );
            }
            return ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              itemCount: centerListController.data.length,
              separatorBuilder: (_, __) => const SizedBox(height: 12),
              itemBuilder: (context, idx) {
                final center = centerListController.data[idx];
                final active = center.status == "Active" ? true : false;

                return CenterListCard(
                  center: center,
                  active: active,
                  onDelete: centerListController.deleteData,
                );
              },
            );
          }),
        ),
      ),
    );
  }
}
