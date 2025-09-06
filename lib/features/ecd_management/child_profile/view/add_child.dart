import 'package:ecd/common/layout/form_layout.dart';
import 'package:ecd/features/ecd_management/child_profile/controller/register_child_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ChildRegistrationPage extends StatelessWidget {
  ChildRegistrationPage({super.key});

  final controller = Get.put(RegisterChildController());
  @override
  Widget build(BuildContext context) {
    return FormLayout(
      formContentController: controller,
      formTitle: "Register New child",
    );
  }
}
