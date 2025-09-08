import 'package:ecd/features/ecd_management/attendance_tracking/model/attendace_model.dart';
import 'package:ecd/features/ecd_management/attendance_tracking/view/attendance_detail.dart';
import 'package:ecd/utils/device/colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class ChildAttendanceCard extends StatelessWidget {
  const ChildAttendanceCard({
    super.key,
    required this.child,
    this.checkable = false,
  });

  final ChildAttendanceModel child;
  final bool checkable;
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
          onTap: null,
          child: Padding(
            padding: const EdgeInsets.all(14.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Title
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        child.fullName,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 6),
                      decoration: BoxDecoration(
                        color: child.status == "Present"
                            ? CColors.primary100
                            : CColors.stateErrorLight,
                        borderRadius: BorderRadius.circular(100),
                      ),
                      child: Text(
                        child.status,
                        style: TextStyle(
                          color: child.status == "Present"
                              ? CColors.primary
                              : CColors.stateError,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    )
                  ],
                ),

                const SizedBox(height: 8),

                // id, age, sex, row
                Row(
                  children: [
                    Text(
                      "ID ${child.id}",
                      style: TextStyle(color: Colors.grey.shade700),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      "Age ${child.age}",
                      style: TextStyle(color: Colors.grey.shade700),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      "Sex ${child.sex}",
                      style: TextStyle(color: Colors.grey.shade700),
                    )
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
