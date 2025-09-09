import 'package:ecd/common/layout/form_layout.dart';
import 'package:ecd/features/ecd_management/monthly_visit/controller/add_monthly_visit_ctrl.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AddMonthlyVisit extends StatelessWidget {
  AddMonthlyVisit({super.key});
  final centerController = Get.put(AddMonthlyVisitController());
  @override
  Widget build(BuildContext context) {
    return FormLayout(
      formContentController: centerController,
      formTitle: "Register Monthly Visit",
    );
  }
}
