import 'package:ecd/common/dialog/delete_dialog.dart';
import 'package:ecd/features/shg_management/monthly_financial/model/monthly_financial_model.dart';
import 'package:ecd/features/shg_management/monthly_financial/view/monthly_financial_detail.dart';

import 'package:ecd/utils/device/colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class MonthlyFinancialCard extends StatelessWidget {
  const MonthlyFinancialCard({
    super.key,
    required this.model,
    // required this.active,
    required this.onDelete,
  });

  final SHGMonthlyFinancialModel model;
  // final bool active;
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
            Get.to(MonthlyFinancialDetail(
                model: model, onEditCenter: (c) {}, onDeleteCenter: (c) {}));
          },
          child: Padding(
            padding: const EdgeInsets.all(14.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    // Container(
                    //   padding: const EdgeInsets.symmetric(
                    //       horizontal: 10, vertical: 6),
                    //   decoration: BoxDecoration(
                    //     color: active
                    //         ? Colors.green.shade50
                    //         : Colors.grey.shade100,
                    //     borderRadius: BorderRadius.circular(100),
                    //   ),
                    //   child: Text(
                    //     active ? 'Active' : 'Inactive',
                    //     style: TextStyle(
                    //       color: active
                    //           ? Colors.green.shade800
                    //           : Colors.grey.shade700,
                    //       fontSize: 12,
                    //       fontWeight: FontWeight.w600,
                    //     ),
                    //   ),
                    // ),
                    Text(
                      model.shg,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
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
                              onDelete(model.name);
                            },
                            onCancel: () {},
                          ),
                        );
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
                // // Title
                // Text(
                //   model.shg,
                //   style: const TextStyle(
                //     fontSize: 16,
                //     fontWeight: FontWeight.w700,
                //   ),
                // ),
                // const SizedBox(height: 8),
                Row(
                  children: [
                    const Icon(
                      Iconsax.wallet,
                      size: 16,
                      color: Colors.grey,
                    ),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        "Total asset ${model.totalAsset}",
                        style: TextStyle(color: Colors.grey.shade700),
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    const Icon(
                      Iconsax.money,
                      size: 16,
                      color: Colors.grey,
                    ),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        "Loan given ${model.loanGivenOut}",
                        style: TextStyle(color: Colors.grey.shade700),
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    const Icon(
                      Iconsax.empty_wallet,
                      size: 16,
                      color: Colors.grey,
                    ),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        "Capital ${model.capitalOfTheGroup}",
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
