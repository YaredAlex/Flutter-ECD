import 'package:ecd/common/layout/form_layout.dart';
import 'package:ecd/features/ecd_management/center_administration/controller/create_center/create_center.dart';
import 'package:ecd/features/ecd_management/center_administration/model/center_detail.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CreateCenter extends StatelessWidget {
  final CenterDetailModel? initialValue;
  CreateCenter({
    super.key,
    this.initialValue,
  });

  @override
  Widget build(BuildContext context) {
    final centerController =
        Get.put(CreateCenterController(model: initialValue));
    return FormLayout(
      formContentController: centerController,
      formTitle: "Create New Center",
    );
  }
}
