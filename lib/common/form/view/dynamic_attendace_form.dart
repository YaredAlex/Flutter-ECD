import 'package:ecd/common/abstact_base/form_content.dart';
import 'package:ecd/common/layout/controller/attendance_layout_controller.dart';
import 'package:ecd/utils/parser/field.dart';
import 'package:flutter/material.dart';

class DynamicAttendanceForm<T> extends StatelessWidget {
  final List<dynamic> fields;

  DynamicAttendanceForm({
    Key? key,
    required this.fields,
    required,
    required this.controller,
    required this.formKey,
  }) : super(key: key);

  GlobalKey<FormState> formKey;
  final AttendanceLayoutController controller;

  @override
  @override
  Widget build(BuildContext context) {
    if (isListOfField(fields)) {
      controller.initFieldsValue(fields as List<Field>);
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
    }

    FormValueView formValue = fields[0] as FormValueView;
    controller.initCustomFieldsValue(formValue.fieldName, formValue);
    return Form(
      key: formKey,
      child: formValue.buildView(context),
    );
  }

  bool isListOfField(dynamic value) {
    return value is List && value.every((e) => e is Field);
  }
}
