import 'package:ecd/common/layout/detail_layout.dart';
import 'package:ecd/features/shg_management/shg_administration/controller/edit_shg.dart';
import 'package:ecd/features/shg_management/shg_administration/model/shg_model.dart';
import 'package:ecd/features/shg_management/shg_administration/view/add_self_helping_group.dart';
import 'package:ecd/utils/device/colors.dart';
import 'package:ecd/utils/device/device_util.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class SHGDetail extends StatelessWidget {
  final SHGModel shg;
  final Function(SHGModel) onEditCenter;
  final Function(SHGModel) onDeleteCenter;
  SHGDetail(
      {required this.shg,
      required this.onEditCenter,
      required this.onDeleteCenter});
  @override
  Widget build(BuildContext context) {
    const itemGap = 16.0;
    return DetailViewLayout(
      titleIcon: Iconsax.shop,
      title: shg.shgName,
      address: shg.getAddress(),
      onDelete: () {},
      onEdit: () {
        Get.to(() => AddSHG(
              shgEdit: SHGEdit.fromModel(shg),
            ));
      },
      content: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            //Title
            Text(
              "SHG Detail",
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(
              height: 16,
            ),
            const SHGDetailCard(
              icon: Iconsax.happyemoji,
              label: "Number of Children",
              data: "-",
            ),
            const SizedBox(
              height: itemGap,
            ),
            SHGDetailCard(
              icon: Iconsax.calendar,
              label: "Start Date",
              data: shg.formationDate != null
                  ? DeviceUtils.dateFormat(shg.formationDate!)
                  : "N/A",
            ),
            const SizedBox(
              height: itemGap,
            ),
            SHGDetailCard(
              icon: Iconsax.user,
              label: "Contact Person",
              data: shg.contactPersonName,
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

class SHGDetailCard extends StatelessWidget {
  const SHGDetailCard({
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
