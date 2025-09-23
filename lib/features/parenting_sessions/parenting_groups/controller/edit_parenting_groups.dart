import 'package:ecd/common/abstact_base/base_edit.dart';
import 'package:ecd/common/abstact_base/base_model.dart';
import 'package:ecd/common/abstact_base/form_content.dart';
import 'package:ecd/features/parenting_sessions/parenting_groups/model/parenting_groups.dart';
import 'package:ecd/utils/parser/field.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ParentingGroupEdit extends BaseEdit {
  final BaseModel? model;
  ParentingGroupEdit({this.model});

  factory ParentingGroupEdit.fromModel(ParentingGroupModel model) {
    return ParentingGroupEdit(model: model);
  }
  @override
  void populateCustomFieldValue(
      String fieldname, Rx<FormValueView> formValueView) {
    if (model == null) return;
    Map<String, dynamic> fieldValues = model!.toJson();
    if (fieldValues.containsKey(fieldname)) {
      formValueView.value
          .setValue(List<Map<String, dynamic>>.from(fieldValues[fieldname]));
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
  // TODO: implement getId
  String get getId => model!.docName;
}
