import 'package:ecd/common/layout/form_layout.dart';
import 'package:ecd/features/ecd_management/center_administration/controller/create_center/create_center.dart';
import 'package:ecd/features/ecd_management/center_administration/controller/center_edit.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CreateCenter extends StatelessWidget {
  final CenterEdit? centerEdit;
  CreateCenter({
    super.key,
    this.centerEdit,
  });

  @override
  Widget build(BuildContext context) {
    final centerController =
        Get.put(CreateCenterController(centerEdit: centerEdit));
    return FormLayout(
      formContentController: centerController,
      formTitle: "Create New Center",
    );
  }
}
