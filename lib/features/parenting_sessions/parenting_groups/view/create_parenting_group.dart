import 'package:ecd/common/layout/form_layout.dart';
import 'package:ecd/features/parenting_sessions/parenting_groups/controller/create_parenting_group.dart';
import 'package:ecd/features/parenting_sessions/parenting_groups/controller/edit_parenting_groups.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CreateParentingGroup extends StatelessWidget {
  ParentingGroupEdit? parentingGroupEdit;
  CreateParentingGroup({super.key, this.parentingGroupEdit});

  @override
  Widget build(BuildContext context) {
    final centerController = Get.put(
        CreateParentingGroupController(parentingGroupEdit: parentingGroupEdit));
    return FormLayout(
      formContentController: centerController,
      formTitle: "Add New Parenting Group",
    );
  }
}
