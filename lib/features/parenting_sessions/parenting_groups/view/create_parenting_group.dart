import 'package:ecd/common/layout/form_layout.dart';
import 'package:ecd/features/parenting_sessions/parenting_groups/controller/create_parenting_group.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CreateParentingGroup extends StatelessWidget {
  CreateParentingGroup({super.key});
  final centerController = Get.put(CreateParentingGroupController());
  @override
  Widget build(BuildContext context) {
    return FormLayout(
      formContentController: centerController,
      formTitle: "Add New Parenting Group",
    );
  }
}
