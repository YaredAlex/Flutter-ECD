import 'package:ecd/common/layout/detail_layout.dart';
import 'package:ecd/features/shg_management/member/controller/edit_shg_member_ctrl.dart';
import 'package:ecd/features/shg_management/member/model/shg_member_model.dart';
import 'package:ecd/features/shg_management/member/view/add_shg_member.dart';
import 'package:ecd/utils/device/device_util.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class SHGMemberDetail extends StatelessWidget {
  final SHGMemberModel member;
  final Function(SHGMemberModel) onEditCenter;
  final Function(SHGMemberModel) onDeleteCenter;
  SHGMemberDetail(
      {required this.member,
      required this.onEditCenter,
      required this.onDeleteCenter});
  @override
  Widget build(BuildContext context) {
    final details = [
      {
        "Full Name": member.fullName,
        "Age": member.age,
        "Joining Date": DeviceUtils.dateFormat(member.joiningDate),
        "Marial Status": member.martialStatus,
        "Group": member.group,
      },
      {
        "Educational Status": member.educationalStatus,
        "Has Income Source": member.hasIncomeSource,
        "Estimate Monthly Income": member.estimateMonthlyIncome,
        "Male Children (<18)": member.maleChildren,
        "Female Children (<18)": member.femaleChildren,
        "Children in School": member.childrenInSchool,
        "Total Family Size": member.totalFamilySize,
        "Chronic Illness Household": member.chronicIllnessHousehold,
        "Meals Per Day": member.mealsPerDay,
        "Access To Health Services": member.accessToHealthServices,
        "Other Nots": member.otherNotes,
        "Individual Goal": member.individualGoal,
      },
    ];
    final titles = [
      "Member Detail",
      "Baseline Socio Economic Status",
    ];
    return DetailViewLayout(
        titleIcon: Iconsax.user,
        title: member.fullName,
        address: member.group,
        onDelete: () {},
        onEdit: () {
          Get.to(() => AddSHGMember(
                shgMemberEdit: SHGMemberEdit.fromModel(member),
              ));
        },
        content: Column(
          children: [
            ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              physics: const NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              itemCount: details.length,
              separatorBuilder: (_, __) => const SizedBox(
                height: 4,
              ),
              itemBuilder: (_, index) {
                var detail = details[index];
                var lists = <Widget>[];
                lists.add(Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  child: Text(
                    titles[index],
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                ));
                for (var e in detail.entries) {
                  lists.add(SHGMemberDetailCard(
                      label: e.key, data: e.value.toString()));
                  lists.add(const SizedBox(
                    height: 8,
                  ));
                }
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: lists,
                );
              },
            ),
          ],
        ));
  }
}

class SHGMemberDetailCard extends StatelessWidget {
  const SHGMemberDetailCard({
    super.key,
    // required this.icon,
    required this.label,
    required this.data,
  });
  // final IconData icon;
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
            // leading: Icon(
            //   icon,
            //   size: 32,
            //   color: CColors.primary,
            // ),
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
