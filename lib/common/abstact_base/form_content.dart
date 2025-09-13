import 'package:flutter/material.dart';

abstract class FormValueView {
  int getLength();
  List<Map<String, dynamic>> getValue();
  Widget buildView(BuildContext context);
}
