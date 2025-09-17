import 'package:ecd/common/layout/form_layout.dart';
import 'package:ecd/features/ecd_management/child_profile/controller/child_profile_edit.dart';
import 'package:ecd/features/ecd_management/child_profile/controller/register_child_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AddChild extends StatelessWidget {
  ChildProfileEdit? childEdit;
  AddChild({super.key, this.childEdit});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(AddChildController(childEdit: childEdit));
    return FormLayout(
      formContentController: controller,
      formTitle: "Register New child",
    );
  }
}
