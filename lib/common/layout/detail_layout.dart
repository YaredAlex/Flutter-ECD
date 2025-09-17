import 'package:ecd/common/app_bar/app_bar.dart';
import 'package:ecd/utils/device/colors.dart';
import 'package:ecd/utils/device/device_util.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class DetailViewLayout extends StatelessWidget {
  final String title;
  final String? address;
  final Widget content;
  final IconData titleIcon;
  final String? centerName;
  final String? calender;
  final String? submittedBy;
  final VoidCallback onEdit;
  final VoidCallback onDelete;
  DetailViewLayout(
      {required this.title,
      this.address,
      required this.content,
      required this.titleIcon,
      this.centerName,
      this.calender,
      this.submittedBy,
      required this.onEdit,
      required this.onDelete});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: CColors.backgroudPrimary,
      appBar: CAppBar(
        backgroundColor: CColors.primary100,
        showLeading: true,
        title: title,
        titleTextStyle: Theme.of(context).textTheme.headlineSmall?.copyWith(),
        height: 30,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          //name and address
          Container(
              padding: const EdgeInsets.symmetric(vertical: 16),
              decoration: const BoxDecoration(color: CColors.primary100),
              child: ListTile(
                leading: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: const BoxDecoration(
                      shape: BoxShape.circle, color: Colors.white),
                  child: Icon(
                    titleIcon,
                    color: CColors.primary,
                    size: 32,
                  ),
                ),
                title: Text(
                  title,
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                subtitle: Column(
                  children: [
                    centerName != null
                        ? Row(children: [
                            const Icon(
                              Iconsax.shop,
                              size: 16,
                              color: CColors.primary200,
                            ),
                            Text(centerName!)
                          ])
                        : SizedBox(),
                    address != null
                        ? Row(children: [
                            const Icon(
                              Iconsax.location,
                              size: 16,
                              color: CColors.primary200,
                            ),
                            const SizedBox(
                              width: 8,
                            ),
                            SizedBox(
                              width: DeviceUtils.getWidth(context) * 0.6,
                              child: Text(
                                address!,
                                softWrap: true,
                              ),
                            )
                          ])
                        : const SizedBox(),
                    calender != null
                        ? Row(children: [
                            const Icon(
                              Iconsax.calendar,
                              size: 16,
                              color: CColors.primary200,
                            ),
                            const SizedBox(
                              width: 8,
                            ),
                            SizedBox(
                              width: DeviceUtils.getWidth(context) * 0.6,
                              child: Text(
                                calender!,
                                softWrap: true,
                              ),
                            )
                          ])
                        : const SizedBox(),
                    submittedBy != null
                        ? Row(children: [
                            const Icon(
                              Iconsax.user,
                              size: 16,
                              color: CColors.primary200,
                            ),
                            const SizedBox(
                              width: 8,
                            ),
                            SizedBox(
                              width: DeviceUtils.getWidth(context) * 0.6,
                              child: Text(
                                "Submitted by $submittedBy",
                                softWrap: true,
                              ),
                            )
                          ])
                        : const SizedBox(),
                  ],
                ),
              )),
          Expanded(
            child: SingleChildScrollView(
              child: content,
            ),
          ),

          Container(
            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
            decoration: const BoxDecoration(color: Colors.white),
            child: Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                      onPressed: onEdit,
                      child: const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text("Edit"),
                          SizedBox(
                            width: 8,
                          ),
                          Icon(Iconsax.edit)
                        ],
                      )),
                ),
                const SizedBox(
                  width: 8,
                ),
                Expanded(
                  child: OutlinedButton(
                      onPressed: onDelete,
                      style: ElevatedButton.styleFrom(
                          side: const BorderSide(
                              color: CColors.stateError, width: 1)),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "Delete",
                            style: Theme.of(context)
                                .textTheme
                                .bodyLarge
                                ?.copyWith(color: CColors.stateError),
                          ),
                          const Icon(
                            Iconsax.trash,
                            color: CColors.stateError,
                          )
                        ],
                      )),
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}
