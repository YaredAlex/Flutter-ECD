import 'package:ecd/common/abstact_base/base_edit.dart';
import 'package:ecd/common/abstact_base/base_model.dart';
import 'package:ecd/common/abstact_base/form_content.dart';
import 'package:ecd/features/ecd_management/attendance_tracking/model/attendance_model.dart';
import 'package:ecd/utils/parser/field.dart';
import 'package:get/get.dart';

class AttendanceEdit extends BaseEdit {
  final BaseModel? model;
  AttendanceEdit({this.model});

  factory AttendanceEdit.fromModel(AttendanceModel model) {
    return AttendanceEdit(model: model);
  }
  @override
  void populateCustomFieldValue(
      String fieldname, Rx<FormValueView> formValueView) {
    if (model == null) return;
    Map<String, dynamic> fieldValues = model!.toJson();
    if (fieldValues.containsKey(fieldname)) {
      formValueView.value.setValue(
        List<Map<String, dynamic>>.from(
          (fieldValues[fieldname] ?? []) as List,
        ),
      );
    }
  }

  @override
  void populateFieldValues(Field f, Rxn<dynamic> fieldValue) {
    if (model == null) return;
    Map<String, dynamic> fieldValues = model!.toJson();
    if (fieldValues.containsKey(f.fieldname)) {
      fieldValue.value = fieldValues[f.fieldname];
    }
  }

  @override
  String get getId => model!.docName;
}
