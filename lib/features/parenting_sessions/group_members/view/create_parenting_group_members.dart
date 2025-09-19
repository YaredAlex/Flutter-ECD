import 'package:ecd/common/layout/form_layout.dart';
import 'package:ecd/features/parenting_sessions/group_members/controller/create_parenting_member_ctrl.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CreateParentingMember extends StatelessWidget {
  CreateParentingMember({super.key});
  final centerController = Get.put(CreateParentingMemberController());
  @override
  Widget build(BuildContext context) {
    return FormLayout(
      formContentController: centerController,
      formTitle: "Add New Parenting Member",
    );
  }
}
