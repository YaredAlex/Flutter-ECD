import 'package:ecd/common/layout/list_view_layout.dart';
import 'package:ecd/features/shg_management/member/controller/shg_member_list_ctrl.dart';
import 'package:ecd/features/shg_management/member/view/add_shg_member.dart';
import 'package:ecd/features/shg_management/member/view/shg_member_list_card.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SHGMemberList extends StatelessWidget {
  SHGMemberList({super.key});

  @override
  Widget build(BuildContext context) {
    SHGMemberListController memberController =
        Get.put(SHGMemberListController());
    return ListContentLayout(
      title: "SHG Member",
      tag: "SHG Member List",
      createBtnText: "Add New Member",
      onSearch: memberController.onSearch,
      showFilter: memberController.showFilter,
      showSort: memberController.showSort,
      onCreateNew: () => Get.to(() => AddSHGMember()),
      content: Expanded(
        child: RefreshIndicator(
          onRefresh: memberController.refresh,
          child: Obx(() {
            if (memberController.isLoading.value) {
              return const Center(
                child: CircularProgressIndicator(),
              );
            }
            return ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              itemCount: memberController.data.length,
              separatorBuilder: (_, __) => const SizedBox(height: 12),
              itemBuilder: (context, idx) {
                final member = memberController.data[idx];
                final active = member.status == "Active" ? true : false;

                return SHGMemberCard(
                  member: member,
                  active: active,
                  onDelete: memberController.deleteData,
                );
              },
            );
          }),
        ),
      ),
    );
  }
}
