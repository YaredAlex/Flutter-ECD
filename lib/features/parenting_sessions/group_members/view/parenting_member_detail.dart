import 'package:ecd/common/layout/detail_layout.dart';
import 'package:ecd/features/parenting_sessions/group_members/controller/edit_group_member.dart';
import 'package:ecd/features/parenting_sessions/group_members/model/parenting_member_model.dart';
import 'package:ecd/features/parenting_sessions/group_members/view/create_parenting_group_members.dart';
import 'package:ecd/utils/device/colors.dart';
import 'package:ecd/utils/device/device_util.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class ParentingMemberDetail extends StatelessWidget {
  final ParentingMemberModel member;
  final Function(ParentingMemberModel) onEditMember;
  final Function(ParentingMemberModel) onDeleteMember;
  ParentingMemberDetail(
      {required this.member,
      required this.onEditMember,
      required this.onDeleteMember});
  @override
  Widget build(BuildContext context) {
    const itemGap = 16.0;
    return DetailViewLayout(
      titleIcon: Iconsax.user,
      title: member.fullName ?? "",
      address: member.getAddress(),
      onDelete: () {},
      onEdit: () {
        Get.to(() => CreateParentingMember(
              groupMemberEdit: GroupMemberEdit(model: member),
            ));
      },
      content: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            //Title
            Text(
              "Parenting Group Member Detail",
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(
              height: 16,
            ),
            ParentingMemberDetailCard(
              icon: Iconsax.shop,
              label: "ECD Center",
              data: "${member.ecdCenter}",
            ),
            const SizedBox(
              height: itemGap,
            ),
            ParentingMemberDetailCard(
              icon: Iconsax.user,
              label: "Sex",
              data: member.sex ?? "-",
            ),
            const SizedBox(
              height: itemGap,
            ),
            ParentingMemberDetailCard(
              icon: Iconsax.mobile,
              label: "Phone",
              data: member.phoneNumber ?? "-",
            ),
            const SizedBox(
              height: 16,
            ),
            ParentingMemberDetailCard(
              icon: Iconsax.emoji_happy,
              label: "Total Children",
              data: member.totalChildrenUnder7.toString(),
            ),
            const SizedBox(
              height: 16,
            ),
            ParentingMemberDetailCard(
              icon: Iconsax.man,
              label: "Male Children",
              data: member.numberMaleChildren.toString(),
            ),
            const SizedBox(
              height: 16,
            ),
            ParentingMemberDetailCard(
              icon: Iconsax.woman,
              label: "Female Children",
              data: member.femaleUnder7.toString(),
            ),
          ],
        ),
      ),
    );
  }
}

class ParentingMemberDetailCard extends StatelessWidget {
  const ParentingMemberDetailCard({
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
