import 'package:ecd/common/form/field.dart';
import 'package:ecd/common/form/form_layout_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DynamicForm extends StatelessWidget {
  final List<Field> fields;
  final void Function(Map<String, dynamic>) onSubmit;

  DynamicForm(
      {Key? key,
      required this.fields,
      required this.onSubmit,
      required,
      required this.controller})
      : super(key: key);

  final _formKey = GlobalKey<FormState>();
  final FormLayoutController controller;

  @override
  Widget build(BuildContext context) {
    controller.initFields(fields);

    return Form(
      key: _formKey,
      child: ListView.separated(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: fields.length + 1,
        separatorBuilder: (_, __) => const SizedBox(height: 16),
        itemBuilder: (ctx, i) {
          debugPrint("index of dynamic_fom $i");
          debugPrint("values are $fields");
          if (i == fields.length) {
            return ElevatedButton(
              onPressed: () {
                if (_formKey.currentState?.validate() ?? false) {
                  onSubmit(controller.data);
                }
              },
              child: const Text("Submit"),
            );
          }

          final field = fields[i];
          final builder = fieldtypeWidgetMap[field.fieldtype];
          if (builder == null) {
            return Text("Unsupported fieldtype: ${field.fieldtype}");
          }

          // return Obx(() => builder(
          //       ctx,
          //       field,
          //       controller.values[field.fieldname].obs, // Rx wrapper
          //     ));
          return builder(
            ctx,
            field,
            controller.values[field.fieldname],
          );
        },
      ),
    );
  }
}
