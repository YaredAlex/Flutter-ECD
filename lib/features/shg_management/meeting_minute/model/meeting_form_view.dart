import 'package:ecd/common/abstact_base/form_content.dart';
import 'package:ecd/features/parenting_sessions/sessions/controller/participant_form_controller.dart';
import 'package:ecd/features/shg_management/meeting_minute/controller/meeting_form_ctrl.dart';
import 'package:ecd/features/shg_management/meeting_minute/model/shg_meeting_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MeetingFormView extends FormValueView {
  List<SHGAttendanceModel> items = [];
  final String fname;
  final MeetingFormController ctrl;
  MeetingFormView({
    required this.fname,
    required this.items,
  }) : ctrl = Get.put(MeetingFormController(items: items));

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
    ctrl.data.value = val.map((e) => SHGAttendanceModel.fromJson(e)).toList();
  }
}
