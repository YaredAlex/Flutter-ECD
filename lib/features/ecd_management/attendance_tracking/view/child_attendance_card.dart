import 'package:ecd/features/ecd_management/attendance_tracking/model/attendance_model.dart';
import 'package:ecd/utils/device/colors.dart';
import 'package:flutter/material.dart';

class ChildAttendanceCard extends StatelessWidget {
  ChildAttendanceCard({
    super.key,
    required this.child,
    this.checkable = false,
    this.toggleCheck,
    this.isChecked = false,
  });

  final ChildAttendanceModel child;
  final bool checkable;
  final Function(String)? toggleCheck;
  final bool isChecked;
  @override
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
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: checkable
              ? () {
                  if (toggleCheck != null) {
                    toggleCheck!(child.id);
                  }
                }
              : null,
          child: Padding(
            padding: const EdgeInsets.all(14.0),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (checkable && toggleCheck != null)
                  Checkbox(
                    value: isChecked,
                    onChanged: (value) {
                      toggleCheck!(child.id);
                    },
                  ),
                const SizedBox(width: 8),

                // Details
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Title + Status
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

                      // id, age, sex
                      Row(
                        children: [
                          Text("ID ",
                              style: Theme.of(context).textTheme.bodySmall),
                          Text(child.id,
                              style: Theme.of(context).textTheme.bodyMedium),
                          const SizedBox(width: 6),
                          Text("Age ",
                              style: Theme.of(context).textTheme.bodySmall),
                          Text("${child.age}",
                              style: Theme.of(context).textTheme.bodyMedium),
                          const SizedBox(width: 6),
                          Text("Sex ",
                              style: Theme.of(context).textTheme.bodySmall),
                          Text("${child.sex}",
                              style: Theme.of(context).textTheme.bodyMedium),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
