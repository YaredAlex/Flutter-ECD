import 'package:ecd/common/layout/form_layout.dart';
import 'package:ecd/features/parenting_sessions/group_members/controller/create_parenting_member_ctrl.dart';
import 'package:ecd/features/parenting_sessions/group_members/controller/edit_group_member.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CreateParentingMember extends StatelessWidget {
  GroupMemberEdit? groupMemberEdit;
  CreateParentingMember({super.key, this.groupMemberEdit});

  @override
  Widget build(BuildContext context) {
    final centerController = Get.put(
        CreateParentingMemberController(groupMemberEdit: groupMemberEdit));
    return FormLayout(
      formContentController: centerController,
      formTitle: "Add New Parenting Member",
    );
  }
}
