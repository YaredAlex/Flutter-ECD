import 'package:ecd/features/shg_management/meeting_minute/model/shg_meeting_model.dart';
import 'package:ecd/features/shg_management/meeting_minute/view/shg_meeting_detail.dart';
import 'package:ecd/utils/device/colors.dart';
import 'package:ecd/utils/device/device_util.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class SHGMeetingListCard extends StatelessWidget {
  const SHGMeetingListCard({
    super.key,
    required this.meeting,
    required this.onDelete,
  });

  final SHGMeetingModel meeting;
  final Function(String id) onDelete;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 8,
            offset: const Offset(0, 3),
          )
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: () {
            Get.to(() => SHGMeetingDetail(
                meeting: meeting,
                onEditSession: (c) {},
                onDeleteSession: (c) {}));
          },
          child: Padding(
            padding: const EdgeInsets.all(14.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Title
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        meeting.shg,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                            color: CColors.backgroudPrimary,
                            borderRadius: BorderRadius.circular(8)),
                        child: Text("Present ${meeting.totalMembersPresent}")),
                    const SizedBox(
                      width: 16,
                    ),
                    Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                            color: CColors.backgroudPrimary,
                            borderRadius: BorderRadius.circular(8)),
                        child: Text("Absent ${meeting.totalMembersAbsent}"))
                  ],
                ),

                const SizedBox(height: 16),

                // Date row
                Row(
                  children: [
                    const Icon(
                      Iconsax.calendar,
                      size: 16,
                      color: Colors.grey,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        DeviceUtils.dateFormat(meeting.meetingDate),
                        style: TextStyle(color: Colors.grey.shade700),
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    const Icon(
                      Iconsax.user,
                      size: 16,
                      color: Colors.grey,
                    ),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        "Submitted by: ${meeting.weeklyModerator}",
                        style: TextStyle(color: Colors.grey.shade700),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
