import 'package:ecd/common/abstact_base/base_model.dart';
import 'package:ecd/common/layout/form_layout.dart';
import 'package:ecd/features/ecd_management/monthly_visit/controller/add_monthly_visit_ctrl.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AddMonthlyVisit extends StatelessWidget {
  BaseModel? initialValues;
  AddMonthlyVisit({super.key, this.initialValues});
  final visitController = Get.put(AddMonthlyVisitController());
  @override
  Widget build(BuildContext context) {
    return FormLayout(
      formContentController: visitController,
      formTitle: "Register Monthly Visit",
    );
  }
}
