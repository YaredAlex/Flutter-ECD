import 'package:ecd/common/layout/detail_layout.dart';
import 'package:ecd/features/parenting_sessions/parenting_groups/controller/edit_parenting_groups.dart';
import 'package:ecd/features/parenting_sessions/parenting_groups/model/parenting_groups.dart';
import 'package:ecd/features/parenting_sessions/parenting_groups/view/create_parenting_group.dart';
import 'package:ecd/utils/device/colors.dart';
import 'package:ecd/utils/device/device_util.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class ParentingGroupDetail extends StatelessWidget {
  final ParentingGroupModel group;
  final Function(ParentingGroupModel) onEditGroup;
  final Function(ParentingGroupModel) onDeleteGroup;
  ParentingGroupDetail(
      {required this.group,
      required this.onEditGroup,
      required this.onDeleteGroup});
  @override
  Widget build(BuildContext context) {
    const itemGap = 16.0;
    return DetailViewLayout(
      titleIcon: Iconsax.profile_2user,
      title: group.groupName,
      address: group.getAddress(),
      onDelete: () {},
      onEdit: () {
        Get.to(() => CreateParentingGroup(
              parentingGroupEdit: ParentingGroupEdit(model: group),
            ));
      },
      content: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            //Title
            Text(
              "Group Detail",
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(
              height: 16,
            ),
            ParentingGroupDetailCard(
              icon: Iconsax.user,
              label: "Facilitator",
              data: "${group.facilitator}",
            ),
            const SizedBox(
              height: itemGap,
            ),
            ParentingGroupDetailCard(
              icon: Iconsax.calendar,
              label: "Meeting Date",
              data: group.meetingDayTime != null
                  ? DeviceUtils.dateFormat(group.meetingDayTime!)
                  : "N/A",
            ),
            const SizedBox(
              height: itemGap,
            ),
            ParentingGroupDetailCard(
              icon: Iconsax.user,
              label: "Local Partner",
              data: group.localPartners ?? "-",
            ),
            const SizedBox(
              height: 16,
            ),
            ParentingGroupDetailCard(
              icon: Iconsax.people,
              label: "About",
              data: group.description ?? "",
            ),
          ],
        ),
      ),
    );
  }
}

class ParentingGroupDetailCard extends StatelessWidget {
  const ParentingGroupDetailCard({
    super.key,
    required this.icon,
    required this.label,
    required this.data,
  });
  final IconData icon;
  final String label;
  final String data;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Container(
          decoration: BoxDecoration(
              color: Colors.white, borderRadius: BorderRadius.circular(10)),
          padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 2),
          child: ListTile(
            leading: Icon(
              icon,
              size: 32,
              color: CColors.primary,
            ),
            title: Text(
              label,
              style: Theme.of(context).textTheme.bodySmall,
            ),
            subtitle: Text(
              data,
              style: Theme.of(context).textTheme.titleMedium,
            ),
          )),
    );
  }
}
