import 'package:ecd/common/layout/list_view_layout.dart';
import 'package:ecd/features/parenting_sessions/facilitators/controller/parenting_facilitator_ctrl.dart';
import 'package:ecd/features/parenting_sessions/facilitators/view/create_parenting_facilitator.dart';
import 'package:ecd/features/parenting_sessions/facilitators/view/parenting_facilitator_card.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ParentingFacilitator extends StatelessWidget {
  ParentingFacilitator({super.key});

  @override
  Widget build(BuildContext context) {
    ParentingFacilitatorController parentingFacilitatorController =
        Get.put(ParentingFacilitatorController());
    return ListContentLayout(
      title: "Parenting Facilitator",
      tag: "ParetningFacilitatorList",
      createBtnText: "Add New Facilitator",
      onSearch: parentingFacilitatorController.onSearch,
      showFilter: parentingFacilitatorController.showFilter,
      showSort: parentingFacilitatorController.showSort,
      onCreateNew: () => Get.to(() => CreateParentingFacilitator()),
      content: Expanded(
        child: RefreshIndicator(
          onRefresh: parentingFacilitatorController.refresh,
          child: Obx(() {
            if (parentingFacilitatorController.isLoading.value) {
              return const Center(
                child: CircularProgressIndicator(),
              );
            }
            return ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              itemCount: parentingFacilitatorController.data.length,
              separatorBuilder: (_, __) => const SizedBox(height: 12),
              itemBuilder: (context, idx) {
                final facilitator = parentingFacilitatorController.data[idx];
                final active = facilitator.isActive;

                return ParentingFacilitatorCard(
                  facilitator: facilitator,
                  active: active,
                  onDelete: parentingFacilitatorController.deleteData,
                );
              },
            );
          }),
        ),
      ),
    );
  }
}
