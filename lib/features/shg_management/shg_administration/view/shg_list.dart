import 'package:ecd/common/layout/list_view_layout.dart';
import 'package:ecd/features/shg_management/shg_administration/controller/shg_list_ctrl.dart';
import 'package:ecd/features/shg_management/shg_administration/view/add_self_helping_group.dart';
import 'package:ecd/features/shg_management/shg_administration/view/shg_list_card.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SHGList extends StatelessWidget {
  SHGList({super.key});

  @override
  Widget build(BuildContext context) {
    SHGListController shgListController = Get.put(SHGListController());
    return ListContentLayout(
      title: "Self Helping Group",
      tag: "SHG List",
      createBtnText: "Create New SHG",
      onSearch: shgListController.onSearch,
      showFilter: shgListController.showFilter,
      showSort: shgListController.showSort,
      onCreateNew: () => Get.to(() => AddSHG()),
      content: Expanded(
        child: RefreshIndicator(
          onRefresh: shgListController.refresh,
          child: Obx(() {
            if (shgListController.isLoading.value) {
              return const Center(
                child: CircularProgressIndicator(),
              );
            }
            return ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              itemCount: shgListController.data.length,
              separatorBuilder: (_, __) => const SizedBox(height: 12),
              itemBuilder: (context, idx) {
                final shg = shgListController.data[idx];
                final active = shg.status == "Active" ? true : false;

                return SHGListCard(
                  shg: shg,
                  active: active,
                  onDelete: shgListController.deleteData,
                );
              },
            );
          }),
        ),
      ),
    );
  }
}
