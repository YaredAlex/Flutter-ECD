import 'package:ecd/common/layout/form_layout.dart';
import 'package:ecd/features/ecd_management/child_profile/controller/register_child_controller.dart';
import 'package:ecd/features/ecd_management/child_profile/model/child_profile.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AddChild extends StatelessWidget {
  ChildProfileModel? initialValue;
  AddChild({super.key, this.initialValue});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(AddChildController(model: initialValue));
    return FormLayout(
      formContentController: controller,
      formTitle: "Register New child",
    );
  }
}
