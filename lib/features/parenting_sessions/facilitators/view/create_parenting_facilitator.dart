import 'package:ecd/common/layout/form_layout.dart';
import 'package:ecd/features/parenting_sessions/facilitators/controller/create_parenting_facilitator_ctrl.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CreateParentingFacilitator extends StatelessWidget {
  CreateParentingFacilitator({super.key});
  final facilitatorController = Get.put(CreateParentingFacilitatorController());
  @override
  Widget build(BuildContext context) {
    return FormLayout(
      formContentController: facilitatorController,
      formTitle: "Add New Facilitator",
    );
  }
}
