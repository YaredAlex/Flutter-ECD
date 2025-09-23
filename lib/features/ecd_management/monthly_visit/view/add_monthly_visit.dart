import 'package:ecd/common/layout/form_layout.dart';
import 'package:ecd/features/ecd_management/monthly_visit/controller/add_monthly_visit_ctrl.dart';
import 'package:ecd/features/ecd_management/monthly_visit/controller/monthly_visit_edit.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AddMonthlyVisit extends StatelessWidget {
  MonthlyVisitEdit? visitEdit;
  AddMonthlyVisit({super.key, this.visitEdit});

  @override
  Widget build(BuildContext context) {
    final visitController =
        Get.put(AddMonthlyVisitController(visitEdit: visitEdit));
    return FormLayout(
      formContentController: visitController,
      formTitle: "Register Monthly Visit",
    );
  }
}
