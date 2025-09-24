import 'package:ecd/common/layout/detail_layout.dart';
import 'package:ecd/features/shg_management/shg_administration/controller/edit_shg.dart';
import 'package:ecd/features/shg_management/shg_administration/model/shg_model.dart';
import 'package:ecd/features/shg_management/shg_administration/view/add_self_helping_group.dart';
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
    final details = [
      {
        "SHG Name": shg.shgName,
        "Associated ECD Center": shg.ecdCenter,
        "Local Partner": shg.localPartners,
        "Formation Date": DeviceUtils.dateFormat(shg.formationDate),
        "Contact Person Name": shg.contactPersonName,
        "Contact Person Phone": shg.contactPersonPhone,
        "Initial Number shgs": shg.initialNumberMembers,
        "Minimum Weekly Saving": shg.minimumWeeklySaving,
        "Group Goal": shg.groupGoal,
      },
      {
        "Region": shg.region,
        "Zone": shg.zone,
        "Woreda": shg.woreda,
        "Kebele": shg.kebele,
      },
    ];
    final titles = [
      "SHG Information",
      "Location",
    ];
    return DetailViewLayout(
        titleIcon: Iconsax.people,
        title: shg.shgName,
        address: shg.getAddress(),
        onDelete: () {},
        onEdit: () {
          Get.to(() => AddSHG(
                shgEdit: SHGEdit.fromModel(shg),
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
                  lists.add(
                      SHGDetailCard(label: e.key, data: e.value.toString()));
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

class SHGDetailCard extends StatelessWidget {
  const SHGDetailCard({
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
