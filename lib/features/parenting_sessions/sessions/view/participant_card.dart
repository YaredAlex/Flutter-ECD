import 'package:ecd/features/parenting_sessions/sessions/model/session_model.dart';
import 'package:ecd/utils/device/colors.dart';
import 'package:flutter/material.dart';

class ParticipantAttendanceCard extends StatelessWidget {
  ParticipantAttendanceCard({
    super.key,
    required this.participant,
    this.checkable = false,
    this.toggleCheck,
    this.isChecked = false,
  });

  final ParticipantModel participant;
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
                    toggleCheck!(participant.id);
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
                      toggleCheck!(participant.id);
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
                              participant.fullName ?? participant.parent1,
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
                              color: participant.attendance == "Present"
                                  ? CColors.primary100
                                  : CColors.stateErrorLight,
                              borderRadius: BorderRadius.circular(100),
                            ),
                            child: Text(
                              participant.attendance,
                              style: TextStyle(
                                color: participant.attendance == "Present"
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
                          SizedBox(
                            width: 10,
                            child: Text(
                              "ID ",
                              style: Theme.of(context).textTheme.bodySmall,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          Text(participant.id,
                              style: Theme.of(context).textTheme.bodyMedium),
                          const SizedBox(width: 6),
                          Text("Female ",
                              style: Theme.of(context).textTheme.bodySmall),
                          Text("${participant.engagementFemale}",
                              style: Theme.of(context).textTheme.bodyMedium),
                          const SizedBox(width: 6),
                          Text("Male ",
                              style: Theme.of(context).textTheme.bodySmall),
                          Text("${participant.engagementMale}",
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
