import 'package:flutter/material.dart';

abstract class FormValueView {
  String get fieldName;
  int getLength();
  List<Map<String, dynamic>> getValue();
  Widget buildView(BuildContext context);
}
