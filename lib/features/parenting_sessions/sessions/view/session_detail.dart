import 'package:ecd/common/layout/detail_layout.dart';
import 'package:ecd/features/parenting_sessions/sessions/controller/edit_session.dart';
import 'package:ecd/features/parenting_sessions/sessions/controller/session_detail_ctrl.dart';
import 'package:ecd/features/parenting_sessions/sessions/model/session_model.dart';
import 'package:ecd/features/parenting_sessions/sessions/view/add_session.dart';
import 'package:ecd/features/parenting_sessions/sessions/view/participant_card.dart';
import 'package:ecd/utils/device/device_util.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class SessionDetail extends StatelessWidget {
  final ParentingSessionModel session;
  final Function(ParentingSessionModel) onEditSession;
  final Function(ParentingSessionModel) onDeleteSession;
  SessionDetail(
      {required this.session,
      required this.onEditSession,
      required this.onDeleteSession});

  @override
  Widget build(BuildContext context) {
    const itemGap = 16.0;
    final detailController =
        Get.put(SessionDetailController(sessionModel: session));
    return DetailViewLayout(
      titleIcon: Iconsax.task_square,
      title: session.parentingGroup,
      calender: DeviceUtils.dateFormat(session.sessionDate),
      submittedBy: session.facilitator,
      onDelete: () {},
      onEdit: () {
        Get.to(() => AddSessionRecord(
              sessionEdit: SessionEdit.fromModel(session),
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
                    return ParticipantAttendanceCard(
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
