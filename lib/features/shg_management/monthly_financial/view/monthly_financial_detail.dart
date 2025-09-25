import 'package:ecd/common/layout/detail_layout.dart';
import 'package:ecd/features/shg_management/monthly_financial/controller/edit_monthly_financial.dart';
import 'package:ecd/features/shg_management/monthly_financial/model/monthly_financial_model.dart';
import 'package:ecd/features/shg_management/monthly_financial/view/add_monthly_financial.dart';
import 'package:ecd/utils/device/device_util.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class MonthlyFinancialDetail extends StatelessWidget {
  final SHGMonthlyFinancialModel model;
  final Function(SHGMonthlyFinancialModel) onEditCenter;
  final Function(SHGMonthlyFinancialModel) onDeleteCenter;
  MonthlyFinancialDetail(
      {required this.model,
      required this.onEditCenter,
      required this.onDeleteCenter});
  @override
  Widget build(BuildContext context) {
    final details = [
      {
        "SHG": model.shg,
        "Location": model.location,
        "Month": model.month,
        "Year": model.year,
        "Date": model.date,
        "Recorded On": DeviceUtils.dateFormat(model.recordedOn),
        "Recorded By": model.recordedBy,
      },
      {
        "Saving": model.saving,
        "Interest": model.interest,
        "Penality": model.penality,
        "Profit From IGA": model.profitFromIga,
        "Gift": model.gift,
        "Income Other": model.incomeOther,
        "Total Income": model.totalIncome,
      },
      {
        "Loan Given Out": model.loanGivenOut,
        "Group IGA Expense": model.groupIgaExpense,
        "Stationary": model.stationary,
        "Others": model.expenseOthers,
        "Remark": model.remark,
        "Total Expense": model.totalExpense,
      },
      {
        "Cash at Hand": model.cashAtHand,
        "Cash at Loan": model.cashAtLoan,
        "Cash at Bank": model.cashAtBank,
        "Total Asset": model.totalAsset,
      },
      {
        "Amount of Loan Given Out": model.amountOfLoanGivenOut,
        "Number of Members Who Take Loans": model.numberOfMembersTakenLoans,
        "External Loans": model.externalLoans,
        "Capital of The Group": model.capitalOfTheGroup,
      },
    ];
    final titles = [
      "Record Information",
      "Income Section",
      "Expense Section",
      "Balance Section",
      "Loan and Capital Status",
    ];
    return DetailViewLayout(
        titleIcon: Iconsax.empty_wallet,
        title: model.shg,
        address: model.location,
        onDelete: () {},
        onEdit: () {
          Get.to(() => AddMonthlyFinancial(
                financialEdit: MonthlyFinancialEdit.fromModel(model),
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
                  lists.add(MonthlyFinancialDetailCard(
                      label: e.key, data: e.value.toString()));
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

class MonthlyFinancialDetailCard extends StatelessWidget {
  const MonthlyFinancialDetailCard({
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
