import 'package:ecd/common/layout/controller/attendance_layout_controller.dart';
import 'package:ecd/utils/parser/field.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DynamicAttendanceForm<T> extends StatelessWidget {
  final List<Field> fields;
  final RxList<T>? data;

  DynamicAttendanceForm(
      {Key? key,
      required this.fields,
      required,
      required this.controller,
      required this.formKey,
      this.data})
      : super(key: key);

  GlobalKey<FormState> formKey;
  final AttendanceLayoutController controller;

  @override
  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.current.value > 0 && data != null) {
        return Column(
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
                    value: controller
                        .attendanceContentController.isSelectAll.value,
                    onChanged:
                        controller.attendanceContentController.toggleAll),
                const SizedBox(width: 8),
                const Text("Select All")
              ],
            ),
            const SizedBox(height: 16),
            ListView.separated(
              physics: const NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              itemCount: data!.length,
              separatorBuilder: (context, index) => const SizedBox(height: 8),
              itemBuilder: (context, index) {
                final child = data![index];
                return controller.attendanceContentController
                    .buildAttendanceCard(child);
              },
            ),
          ],
        );
      }

      // Initialize FieldsValue
      controller.initFieldsValue(fields);

      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12),
        child: Form(
          key: formKey,
          child: ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: fields.length,
            separatorBuilder: (_, __) => const SizedBox(height: 16),
            itemBuilder: (ctx, i) {
              final field = fields[i];
              final builder = fieldtypeWidgetMap[field.fieldtype];
              if (builder == null) {
                return Text("Unsupported fieldtype: ${field.fieldtype}");
              }
              if (controller.fieldValues[field.fieldname] == null) {
                return Text(
                  "Value Null is not subtype of Rxn<dynamic> "
                  "${controller.fieldValues[field.fieldname]}",
                );
              }

              return builder(
                ctx,
                field,
                controller.fieldValues[field.fieldname],
              );
            },
          ),
        ),
      );
    });
  }
}
