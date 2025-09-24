import 'package:ecd/features/parenting_sessions/sessions/model/session_model.dart';
import 'package:ecd/features/parenting_sessions/sessions/view/session_detail.dart';
import 'package:ecd/utils/device/colors.dart';
import 'package:ecd/utils/device/device_util.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class SessionListCard extends StatelessWidget {
  const SessionListCard({
    super.key,
    required this.session,
    required this.onDelete,
  });

  final ParentingSessionModel session;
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
            Get.to(() => SessionDetail(
                session: session,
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
                        session.parentingGroup,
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
                        child: Text("${session.totalParentsPresent}")),
                    const SizedBox(
                      width: 16,
                    ),
                    Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                            color: CColors.backgroudPrimary,
                            borderRadius: BorderRadius.circular(8)),
                        child: Text("${session.totalParentsAbsent}"))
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
                        DeviceUtils.dateFormat(session.sessionDate),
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
                        "Submitted by: ${session.facilitator}",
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
