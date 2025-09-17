import 'package:ecd/common/abstact_base/form_content.dart';
import 'package:ecd/utils/parser/field.dart';
import 'package:get/get.dart';

abstract class BaseEdit {
  String get getId;
  void populateFieldValues(Field f, Rxn<dynamic> fieldValue);
  void populateCustomFieldValue(
      String fieldname, Rx<FormValueView> formValueView);
}
