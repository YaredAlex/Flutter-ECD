import 'package:flutter/material.dart';

abstract class FormValueView {
  String get fieldName;
  int getLength();
  List<Map<String, dynamic>> getValue();
  void setValue(List<Map<String, dynamic>> val);
  Widget buildView(BuildContext context);
}
