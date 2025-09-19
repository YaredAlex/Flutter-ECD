import 'package:ecd/common/layout/list_view_layout.dart';
import 'package:ecd/features/parenting_sessions/group_members/controller/parenting_member_ctrl.dart';
import 'package:ecd/features/parenting_sessions/group_members/view/create_parenting_group_members.dart';
import 'package:ecd/features/parenting_sessions/group_members/view/parenting_member_card.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ParentingGroupMember extends StatelessWidget {
  ParentingGroupMember({super.key});

  @override
  Widget build(BuildContext context) {
    ParentingMemberController parentingMemberController =
        Get.put(ParentingMemberController());
    return ListContentLayout(
      title: "Parenting Group Members",
      tag: "ParentingGroupMemberList",
      createBtnText: "Add New Member",
      onSearch: parentingMemberController.onSearch,
      showFilter: parentingMemberController.showFilter,
      showSort: parentingMemberController.showSort,
      onCreateNew: () => Get.to(() => CreateParentingMember()),
      content: Expanded(
        child: RefreshIndicator(
          onRefresh: parentingMemberController.refresh,
          child: Obx(() {
            if (parentingMemberController.isLoading.value) {
              return const Center(
                child: CircularProgressIndicator(),
              );
            }
            return ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              itemCount: parentingMemberController.data.length,
              separatorBuilder: (_, __) => const SizedBox(height: 12),
              itemBuilder: (context, idx) {
                final member = parentingMemberController.data[idx];
                final active = member.status == "Active" ? true : false;

                return ParentingMemberCard(
                  member: member,
                  active: active,
                  onDelete: parentingMemberController.deleteData,
                );
              },
            );
          }),
        ),
      ),
    );
  }
}
