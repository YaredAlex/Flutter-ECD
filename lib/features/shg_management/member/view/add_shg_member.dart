import 'package:ecd/common/layout/form_layout.dart';
import 'package:ecd/features/shg_management/member/controller/add_shg_member_ctrl.dart';
import 'package:ecd/features/shg_management/member/controller/edit_shg_member_ctrl.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AddSHGMember extends StatelessWidget {
  final SHGMemberEdit? shgMemberEdit;
  AddSHGMember({
    super.key,
    this.shgMemberEdit,
  });

  @override
  Widget build(BuildContext context) {
    final centerController =
        Get.put(AddSHGMemberController(shgMemberEdit: shgMemberEdit));
    return FormLayout(
      formContentController: centerController,
      formTitle: "Add New Member",
    );
  }
}
