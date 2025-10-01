import 'package:ecd/common/form/view/photo_form.dart';
import 'package:ecd/common/layout/detail_layout.dart';
import 'package:ecd/features/ecd_management/center_administration/controller/center_detail_ctrl.dart';
import 'package:ecd/features/ecd_management/center_administration/controller/edit_center.dart';
import 'package:ecd/features/ecd_management/center_administration/model/center_detail.dart';
import 'package:ecd/features/ecd_management/center_administration/view/create_center/create_center.dart';
import 'package:ecd/utils/device/colors.dart';
import 'package:ecd/utils/device/device_util.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class CenterDetail extends StatelessWidget {
  final CenterDetailModel center;
  final Function(CenterDetailModel) onEditCenter;
  final Function(CenterDetailModel) onDeleteCenter;
  late final CenterDetailController ctrl;
  CenterDetail(
      {required this.center,
      required this.onEditCenter,
      required this.onDeleteCenter}) {
    ctrl = Get.put(CenterDetailController(center: center));
  }
  @override
  Widget build(BuildContext context) {
    const itemGap = 16.0;
    return DetailViewLayout(
      titleIcon: Iconsax.shop,
      title: center.centerName,
      address: center.getAddress(),
      onDelete: () {},
      onEdit: () {
        Get.to(() => CreateCenter(
              centerEdit: CenterEdit.fromModel(center),
            ));
      },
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
            Obx(
              () => ctrl.isLoading.value
                  ? const Center(
                      child: CircularProgressIndicator(),
                    )
                  : PhotoForm(
                          fname: "photos",
                          initialImages:
                              center.images ?? <Map<String, dynamic>>[],
                          showPicker: false)
                      .buildView(context),
            )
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
