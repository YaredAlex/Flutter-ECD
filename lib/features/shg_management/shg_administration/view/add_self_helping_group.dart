import 'package:ecd/common/layout/form_layout.dart';
import 'package:ecd/features/shg_management/shg_administration/controller/add_shg_ctrl.dart';
import 'package:ecd/features/shg_management/shg_administration/controller/edit_shg.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AddSHG extends StatelessWidget {
  final SHGEdit? shgEdit;
  AddSHG({
    super.key,
    this.shgEdit,
  });

  @override
  Widget build(BuildContext context) {
    final centerController = Get.put(AddSHGController(shgEdit: shgEdit));
    return FormLayout(
      formContentController: centerController,
      formTitle: "Create New SHG",
    );
  }
}
