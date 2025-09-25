import 'package:ecd/common/layout/form_layout.dart';
import 'package:ecd/features/shg_management/monthly_financial/controller/add_monthly_financial_ctrl.dart';
import 'package:ecd/features/shg_management/monthly_financial/controller/edit_monthly_financial.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AddMonthlyFinancial extends StatelessWidget {
  final MonthlyFinancialEdit? financialEdit;
  AddMonthlyFinancial({
    super.key,
    this.financialEdit,
  });

  @override
  Widget build(BuildContext context) {
    final centerController =
        Get.put(AddMonthlyFinancialController(financialEdit: financialEdit));
    return FormLayout(
      formContentController: centerController,
      formTitle: "Add New Finance",
    );
  }
}
