import 'package:ecd/common/abstact_base/form_content.dart';
import 'package:ecd/utils/parser/field.dart';
import 'package:ecd/common/layout/controller/form_layout_controller.dart';
import 'package:flutter/material.dart';

class DynamicForm extends StatelessWidget {
  final List<dynamic> fields;
  final void Function(Map<String, dynamic>) onSubmit;

  DynamicForm(
      {Key? key,
      required this.fields,
      required this.onSubmit,
      required,
      required this.controller,
      required this.formKey})
      : super(key: key);

  GlobalKey<FormState> formKey;
  final FormLayoutController controller;

  @override
  Widget build(BuildContext context) {
    //Initialize FieldsValue
    if (isListOfField(fields)) {
      controller.initFieldsValue(fields as List<Field>);

      return Form(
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
                  "Value Null is not subtype of Rxn<dynamic> ${controller.fieldValues[field.fieldname]}");
            }

            return builder(
              ctx,
              field,
              controller.fieldValues[field.fieldname],
            );
          },
        ),
      );
    }
    //Custom Form Field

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
