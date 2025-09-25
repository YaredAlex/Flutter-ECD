import 'package:ecd/common/layout/list_view_layout.dart';
import 'package:ecd/features/shg_management/meeting_minute/controller/shg_meeting_list_ctrl.dart';
import 'package:ecd/features/shg_management/meeting_minute/view/add_shg_meeting.dart';
import 'package:ecd/features/shg_management/meeting_minute/view/shg_meeting_list_card.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SHGMeetingList extends StatelessWidget {
  const SHGMeetingList({super.key});

  @override
  Widget build(BuildContext context) {
    SHGMeetingListController shgMeetingListController =
        Get.put(SHGMeetingListController());
    return ListContentLayout(
      title: "Meeting List",
      tag: "Meeting Data",
      createBtnText: "Add New Meeting",
      onSearch: shgMeetingListController.onSearch,
      showFilter: shgMeetingListController.showFilter,
      showSort: shgMeetingListController.showSort,
      onCreateNew: () => Get.to(() => AddSHGMeeting()),
      content: Expanded(
        child: RefreshIndicator(
          onRefresh: shgMeetingListController.refresh,
          child: Obx(() {
            if (shgMeetingListController.isLoading.value) {
              return const Center(
                child: CircularProgressIndicator(),
              );
            }
            return ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              itemCount: shgMeetingListController.data.length,
              separatorBuilder: (_, __) => const SizedBox(height: 12),
              itemBuilder: (context, idx) {
                final meeting = shgMeetingListController.data[idx];
                // final active = session.status == "Active" ? true : false;
                return SHGMeetingListCard(
                  meeting: meeting,
                  onDelete: shgMeetingListController.deleteData,
                );
              },
            );
          }),
        ),
      ),
    );
  }
}
