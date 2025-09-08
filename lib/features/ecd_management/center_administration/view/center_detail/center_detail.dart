import 'package:ecd/common/container/shadow_container.dart';
import 'package:ecd/common/layout/detail_layout.dart';
import 'package:ecd/features/ecd_management/center_administration/model/center_detail.dart';
import 'package:ecd/utils/device/colors.dart';
import 'package:ecd/utils/device/device_util.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class CenterDetail extends StatelessWidget {
  final CenterDetailModel center;
  final Function(CenterDetailModel) onEditCenter;
  final Function(CenterDetailModel) onDeleteCenter;
  CenterDetail(
      {required this.center,
      required this.onEditCenter,
      required this.onDeleteCenter});
  @override
  Widget build(BuildContext context) {
    const itemGap = 16.0;
    return DetailViewLayout(
      titleIcon: Iconsax.shop,
      title: center.centerName,
      address: center.getAddress(),
      content: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            //Title
            Text(
              "Center Detail",
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(
              height: 16,
            ),
            const CenterDetailCard(
              icon: Iconsax.happyemoji,
              label: "Number of Children",
              data: "-",
            ),
            const SizedBox(
              height: itemGap,
            ),
            CenterDetailCard(
              icon: Iconsax.calendar,
              label: "Start Date",
              data: center.startDate != null
                  ? DeviceUtils.dateFormat(center.startDate!)
                  : "N/A",
            ),
            const SizedBox(
              height: itemGap,
            ),
            CenterDetailCard(
              icon: Iconsax.user,
              label: "Facilitator",
              data: center.facilitatorName ?? "-",
            ),
            const SizedBox(
              height: 16,
            ),
            //PhotoSection
            Text(
              "Photo Gallery",
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(
              height: 16,
            ),
            //Photo Gallery showing in grid manner calculating number of column for displaying 116x129 image
            GridView.builder(
              shrinkWrap: true, // Important for embedding inside scroll
              physics:
                  const NeverScrollableScrollPhysics(), // disable GridView scroll
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                mainAxisSpacing: 10,
                crossAxisSpacing: 10,
                childAspectRatio: 116 / 129, // keeps image ratio
              ),
              itemCount: 4,
              itemBuilder: (context, index) {
                return ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: const ContainerWithShadow(child: Text("image")),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class CenterDetailCard extends StatelessWidget {
  const CenterDetailCard({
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
