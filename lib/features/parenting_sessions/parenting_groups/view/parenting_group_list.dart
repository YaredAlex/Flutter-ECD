import 'package:ecd/common/layout/list_view_layout.dart';
import 'package:ecd/features/parenting_sessions/parenting_groups/controller/parenting_groups_ctrl.dart';
import 'package:ecd/features/parenting_sessions/parenting_groups/view/create_parenting_group.dart';
import 'package:ecd/features/parenting_sessions/parenting_groups/view/parenting_group_card.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ParentingGroups extends StatelessWidget {
  ParentingGroups({super.key});

  @override
  Widget build(BuildContext context) {
    ParentingGroupController parentingGroupController =
        Get.put(ParentingGroupController());
    return ListContentLayout(
      title: "Parenting Group",
      tag: "ParentingGroupList",
      createBtnText: "Add New Group",
      onSearch: parentingGroupController.onSearch,
      showFilter: parentingGroupController.showFilter,
      showSort: parentingGroupController.showSort,
      onCreateNew: () => Get.to(() => CreateParentingGroup()),
      content: Expanded(
        child: RefreshIndicator(
          onRefresh: parentingGroupController.refresh,
          child: Obx(() {
            if (parentingGroupController.isLoading.value) {
              return const Center(
                child: CircularProgressIndicator(),
              );
            }
            return ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              itemCount: parentingGroupController.data.length,
              separatorBuilder: (_, __) => const SizedBox(height: 12),
              itemBuilder: (context, idx) {
                final group = parentingGroupController.data[idx];
                final active = group.status == "Active" ? true : false;

                return ParentingGroupCard(
                  group: group,
                  active: active,
                  onDelete: parentingGroupController.deleteData,
                );
              },
            );
          }),
        ),
      ),
    );
  }
}
