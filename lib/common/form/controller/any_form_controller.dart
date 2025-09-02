import 'package:ecd/common/form/field.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

abstract class AnyFormController extends GetxController {
  Map<String, Widget> fieldtypeWidgetMap = {};

  String onSubmit();

  List<String> getStepTitles();

  List<List<Map<String, dynamic>>> extractAllFields();
  List<Field> getField(int index);
  //extract fields from frappeMetadata
}
