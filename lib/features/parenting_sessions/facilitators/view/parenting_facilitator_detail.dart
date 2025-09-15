import 'package:ecd/common/layout/detail_layout.dart';
import 'package:ecd/features/parenting_sessions/facilitators/model/parenting_facilitator_model.dart';
import 'package:ecd/features/parenting_sessions/parenting_groups/model/parenting_groups.dart';
import 'package:ecd/utils/device/colors.dart';
import 'package:ecd/utils/device/device_util.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class ParentingFacilitatorDetail extends StatelessWidget {
  final ParentingFacilitatorModel facilitator;
  final Function(ParentingGroupModel) onEditFacilitator;
  final Function(ParentingGroupModel) onDeleteFacilitator;
  ParentingFacilitatorDetail(
      {required this.facilitator,
      required this.onEditFacilitator,
      required this.onDeleteFacilitator});
  @override
  Widget build(BuildContext context) {
    const itemGap = 16.0;
    return DetailViewLayout(
      titleIcon: Iconsax.user,
      title: facilitator.fullName,
      address: facilitator.assignedCenter ?? "-",
      content: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            //Title
            Text(
              "Facilitator Detail",
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(
              height: 16,
            ),
            ParentingFactilitatorDetailCard(
              icon: Iconsax.mobile,
              label: "Phone Number",
              data: "${facilitator.mobileNo}",
            ),
            const SizedBox(
              height: itemGap,
            ),
            ParentingFactilitatorDetailCard(
              icon: Iconsax.message,
              label: "Email Address",
              data: facilitator.email ?? "-",
            ),
            const SizedBox(
              height: itemGap,
            ),
            ParentingFactilitatorDetailCard(
              icon: Iconsax.user,
              label: "Bio",
              data: facilitator.bio ?? "-",
            ),
            const SizedBox(
              height: 16,
            ),
          ],
        ),
      ),
    );
  }
}

class ParentingFactilitatorDetailCard extends StatelessWidget {
  const ParentingFactilitatorDetailCard({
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
