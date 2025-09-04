import 'package:ecd/common/form/view/form_layout.dart';
import 'package:ecd/features/ecd_management/controller/create_center/create_center.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CreateCenter extends StatelessWidget {
  CreateCenter({super.key});
  final centerController = Get.put(CreateCenterController());
  @override
  Widget build(BuildContext context) {
    return FormLayout(
      formContentController: centerController,
      formTitle: "Create New Center",
    );
  }
}
