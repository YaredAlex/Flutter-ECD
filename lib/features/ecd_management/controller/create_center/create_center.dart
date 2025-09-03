import 'dart:convert';
import 'package:ecd/common/form/controller/any_form_controller.dart';
import 'package:ecd/utils/mixins/field_storage_mixin.dart';
import 'package:ecd/utils/mixins/serializer/field_serializer_mixin.dart';
import 'package:ecd/utils/mixins/tab_creation_mixin.dart';
import 'package:ecd/utils/parser/field.dart';
import 'package:ecd/common/form/sample_data/data.dart';
import 'package:flutter/material.dart';

class CreateCenterController extends AnyFormController
    with FieldStorageMixin, TabCreationMixin, FieldSerializerMixin {
  List<List<Field>> tabs = [];
  List<String> stepTitles = [];

  CreateCenterController() {
    docType = "ECD Center";
    isLoading.value = true;
    hasForm(docType).then((value) async {
      if (value) {
        await initializeForm(docType);
      } else {
        await fetchForm(docType);
        await initializeForm(docType);
      }
      // done loading
      isLoading.value = false;
      isReady.value = true;
    });
  }
  Future<void> fetchForm(String docType) async {
    //getform from server
    List<int> bytes = base64.decode(base64Str);
    String jsonStr = utf8.decode(bytes);
    Map<String, dynamic> jsonData = jsonDecode(jsonStr);
    debugPrint("Fields => saving form ${jsonData['message']['fields'].length}");
    List<dynamic> rawFields = jsonData['message']['fields'];
    List<Map<String, dynamic>> fields =
        rawFields.map((e) => Map<String, dynamic>.from(e)).toList();
    saveForm(fields, docType);
  }

  Future<void> initializeForm(docType) async {
    List<Map<String, dynamic>> jsonData = await loadFormStorage(docType);
    debugPrint("Fields => ${jsonData.length}");
    //mixin
    //Directly passing List of fields as json
    List<Field> fields = fromJsonToList(jsonData);
    TabsWithStepTitle tabsWithStepTitle = getTabsWithStepTitle(fields);
    tabs = tabsWithStepTitle.tabs;
    stepTitles = tabsWithStepTitle.stepTitles;
  }

  @override
  String onSubmit() {
    isSubmitting.value = true;
    return "faild";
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
