import 'package:ecd/common/layout/list_view_layout.dart';
import 'package:ecd/features/ecd_management/child_profile/controller/child_list_controller.dart';
import 'package:ecd/features/ecd_management/child_profile/view/add_child.dart';
import 'package:ecd/features/ecd_management/child_profile/view/child_list_card.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ChildProfileList extends StatelessWidget {
  const ChildProfileList({super.key});

  @override
  Widget build(BuildContext context) {
    ChildListController childListController = Get.put(ChildListController());
    return ListContentLayout(
      title: "Child Profile",
      tag: "Child Profile Data",
      createBtnText: "Register New Child",
      onSearch: childListController.onSearch,
      showFilter: childListController.showFilter,
      showSort: childListController.showSort,
      onCreateNew: () => Get.to(() => ChildRegistrationPage()),
      content: Expanded(
        child: RefreshIndicator(
          onRefresh: childListController.refresh,
          child: Obx(() {
            if (childListController.isLoading.value) {
              return const Center(
                child: CircularProgressIndicator(),
              );
            }
            return ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              itemCount: childListController.data.length,
              separatorBuilder: (_, __) => const SizedBox(height: 12),
              itemBuilder: (context, idx) {
                final child = childListController.data[idx];
                final active = child.childStatus == "Active" ? true : false;

                // return Container();

                return ChildListCard(
                  child: child,
                  active: active,
                  onDelete: childListController.deleteData,
                );
              },
            );
          }),
        ),
      ),
    );
  }
}
