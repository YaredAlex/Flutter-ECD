import 'package:ecd/common/abstact_base/form_content.dart';
import 'package:ecd/features/ecd_management/attendance_tracking/controller/children_attendance_form_controller.dart';
import 'package:ecd/features/ecd_management/attendance_tracking/model/attendance_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ChildrenAttendanceFormView extends FormValueView {
  List<ChildAttendanceModel> items = [];
  final String fname;
  final ChildrenAttendanceFormController ctrl;
  ChildrenAttendanceFormView({
    required this.fname,
    required this.items,
  }) : ctrl = Get.put(ChildrenAttendanceFormController(items: items));

  @override
  Widget buildView(BuildContext context) {
    return Obx(
      () => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 16),
          Text(
            "List",
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Checkbox(
                  value: ctrl.isSelectAll.value, onChanged: ctrl.toggleAll),
              const SizedBox(width: 8),
              const Text("Select All")
            ],
          ),
          const SizedBox(height: 16),
          ListView.separated(
            physics: const NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            itemCount: ctrl.data.length,
            separatorBuilder: (context, index) => const SizedBox(height: 8),
            itemBuilder: (context, index) {
              final child = ctrl.data[index];
              return Obx(() => ctrl.buildAttendanceCard(child));
            },
          ),
        ],
      ),
    );
  }

  @override
  List<Map<String, dynamic>> getValue() {
    return ctrl.data.map((e) => e.toJson()).toList();
  }

  @override
  int getLength() {
    return ctrl.data.length;
  }

  @override
  String get fieldName => fname;

  @override
  void setValue(List<Map<String, dynamic>> val) {
    debugPrint("provided values are $val");
    ctrl.data.value = val.map((e) => ChildAttendanceModel.fromJson(e)).toList();
  }
}
