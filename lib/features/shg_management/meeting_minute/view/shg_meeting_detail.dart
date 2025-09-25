import 'package:ecd/common/layout/detail_layout.dart';
import 'package:ecd/features/shg_management/meeting_minute/controller/edit_shg_meeting.dart';
import 'package:ecd/features/shg_management/meeting_minute/controller/shg_meeting_detail_ctrl.dart';
import 'package:ecd/features/shg_management/meeting_minute/model/shg_meeting_model.dart';
import 'package:ecd/features/shg_management/meeting_minute/view/add_shg_meeting.dart';
import 'package:ecd/features/shg_management/meeting_minute/view/meeting_card.dart';
import 'package:ecd/utils/device/device_util.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class SHGMeetingDetail extends StatelessWidget {
  final SHGMeetingModel meeting;
  final Function(SHGMeetingModel) onEditSession;
  final Function(SHGMeetingModel) onDeleteSession;
  SHGMeetingDetail(
      {required this.meeting,
      required this.onEditSession,
      required this.onDeleteSession});

  @override
  Widget build(BuildContext context) {
    const itemGap = 16.0;
    final detailController =
        Get.put(SHGMeetingDetailController(meetingModel: meeting));
    return DetailViewLayout(
      titleIcon: Iconsax.task_square,
      title: meeting.shg,
      calender: DeviceUtils.dateFormat(meeting.meetingDate),
      submittedBy: meeting.weeklyModerator,
      onDelete: () {},
      onEdit: () {
        Get.to(() => AddSHGMeeting(
              meetingEdit: SHGMeetingEdit.fromModel(meeting),
            ));
      },
      content: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            //Title
            Text(
              "Participant List",
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(
              height: 16,
            ),
            // List of children
            Obx(() {
              if (detailController.isLoading.value) {
                return const Center(
                  child: CircularProgressIndicator(),
                );
              }
              if (detailController.data.isEmpty) {
                return const Center(
                  child: Text("No participant data available."),
                );
              }
              return ListView.separated(
                  physics: const NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                  itemCount: detailController.data.length,
                  separatorBuilder: (context, index) =>
                      const SizedBox(height: itemGap),
                  itemBuilder: (context, index) {
                    final participant = detailController.data[index];
                    return MeetingAttendanceCard(
                      participant: participant,
                      checkable: false,
                    );
                  });
            })
          ],
        ),
      ),
    );
  }
}
