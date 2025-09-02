import 'dart:convert';
import 'package:ecd/common/form/controller/any_form_controller.dart';
import 'package:ecd/common/form/field.dart';
import 'package:ecd/common/form/sample_data/data.dart';
import 'package:flutter/material.dart';

class CreateCenterController extends AnyFormController {
  List<List<Field>> tabs = [];
  List<String> stepTitles = [];

  CreateCenterController() {
    List<int> bytes = base64.decode(base64Str);
    // Convert bytes to string for sample data
    String normalStr = utf8.decode(bytes);
    Map<String, dynamic> jsonData = jsonDecode(normalStr);
    debugPrint("Fields => ${jsonData['message']['fields'].length}");
    List<Field> fields = (jsonData['message']['fields'] as List)
        .map((f) => Field(
            fieldtype: f['fieldtype'],
            fieldname: f['fieldname'],
            label: f['label'] ?? "",
            reqd: f['reqd'] == 1 ? true : false,
            options: f['options'] != null ? f['options'].split("\n") : [""]))
        .toList();
    //creating tabs
    List<Field> tabSection = [];
    for (int i = 0; i < fields.length + 1; i++) {
      if (i == fields.length) {
        tabs.add(tabSection);
      } else if (fields[i].fieldtype == 'Tab Break') {
        tabs.add([...tabSection]);
        tabSection = [];
        stepTitles.add(fields[i].label);
      } else {
        if (tabSection.isEmpty && fields[i].fieldtype == "Section Break") {
          fields[i].showDivider = false;
        }
        tabSection.add(fields[i]);
      }
    }

    //Check if stepTitle and tabs have same length
    if (tabs.length != stepTitles.length) {
      stepTitles.insert(0, "Detail");
    }
  }
  @override
  String onSubmit() {
    // TODO: implement onSubmit
    throw UnimplementedError();
  }

  @override
  List<List<Map<String, dynamic>>> extractAllFields() {
    // TODO: implement extractAllFields
    throw UnimplementedError();
  }

  @override
  List<String> getStepTitles() {
    // TODO longText create overflow;
    return stepTitles;
  }

  @override
  List<Field> getField(int index) {
    return tabs[index];
  }
}
