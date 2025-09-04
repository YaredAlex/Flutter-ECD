import 'package:ecd/common/container/sort_filter_container.dart';
import 'package:ecd/common/scaffold/list_scaffold.dart';
import 'package:ecd/features/ecd_management/controller/center_list/center_list_controller.dart';
import 'package:ecd/features/ecd_management/view/center_list_card.dart';
import 'package:ecd/features/ecd_management/view/create_center/create_center.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class CenterAdministration extends StatelessWidget {
  CenterAdministration({super.key});

  @override
  Widget build(BuildContext context) {
    CenterListController centerListController = Get.put(CenterListController());
    return ListScafold(
      title: "Center",
      tag: "Center List",
      onSearch: centerListController.onSearch,
      body: Column(
        children: [
          // Filter box: Sort and Filter buttons
          SortFilterContainer(
            title: "ECD Center",
            showFilter: centerListController.showFilter,
            showSort: centerListController.showSort,
          ),

          const SizedBox(height: 12),

          // List of center cards
          Expanded(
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
          //Bottom Action
          Container(
            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
            decoration: const BoxDecoration(color: Colors.white),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Get.to(() => CreateCenter());
                },
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("Create New Center "),
                    SizedBox(
                      width: 4,
                    ),
                    Icon(Iconsax.add)
                  ],
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}
