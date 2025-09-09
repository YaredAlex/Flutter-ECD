import 'package:ecd/common/dialog/delete_dialog.dart';
import 'package:ecd/features/ecd_management/child_profile/model/child_profile.dart';
import 'package:ecd/features/ecd_management/child_profile/view/child_porfile_detail.dart';
import 'package:ecd/utils/device/colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class ChildListCard extends StatelessWidget {
  const ChildListCard({
    super.key,
    required this.child,
    required this.active,
    required this.onDelete,
  });

  final ChildProfileModel child;
  final bool active;
  final Function(String id) onDelete;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 8,
            offset: const Offset(0, 3),
          )
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: () {
            Get.to(() => ChildProfileDetail(child: child));
          },
          child: Padding(
            padding: const EdgeInsets.all(14.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Top row: status chip (left) and delete icon (right)
                Row(
                  children: [
                    // status chip
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 6),
                      decoration: BoxDecoration(
                        color: active
                            ? Colors.green.shade50
                            : Colors.grey.shade100,
                        borderRadius: BorderRadius.circular(100),
                      ),
                      child: Text(
                        active ? 'Active' : 'Inactive',
                        style: TextStyle(
                          color: active
                              ? Colors.green.shade800
                              : Colors.grey.shade700,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),

                    const Spacer(),

                    // delete
                    InkWell(
                      onTap: () {
                        showDialog(
                          context: context,
                          builder: (ctx) => DeleteConfirmationDialog(
                            title: 'Are you sure you want to delete?',
                            onConfirm: () {
                              onDelete(child.name);
                            },
                            onCancel: () {},
                          ),
                        );
                        ;
                      },
                      borderRadius: BorderRadius.circular(20),
                      child: Container(
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: CColors.stateError),
                          color: Colors.white,
                        ),
                        child: const Icon(
                          Iconsax.trash,
                          size: 18,
                          color: CColors.stateError,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 12),

                // Title
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        child.childFullName,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                            color: CColors.backgroudPrimary,
                            borderRadius: BorderRadius.circular(8)),
                        child: Text(child.sex)),
                    const SizedBox(
                      width: 16,
                    ),
                    Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                            color: CColors.backgroudPrimary,
                            borderRadius: BorderRadius.circular(8)),
                        child: Text("${child.age} years old"))
                  ],
                ),

                const SizedBox(height: 8),
                // Location row
                Row(
                  children: [
                    const Icon(
                      Icons.location_on_outlined,
                      size: 16,
                      color: Colors.grey,
                    ),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        child.getAddress(),
                        style: TextStyle(color: Colors.grey.shade700),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    const Icon(
                      Iconsax.shop,
                      size: 16,
                      color: Colors.grey,
                    ),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        child.centerName,
                        style: TextStyle(color: Colors.grey.shade700),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
