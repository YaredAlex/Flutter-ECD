import 'package:ecd/utils/parser/field.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

abstract class AnyFormController extends GetxController {
  Map<String, Widget> fieldtypeWidgetMap = {};
  final RxBool isLoading = true.obs;
  final RxBool isSubmitting = false.obs;
  final RxBool isReady = false.obs;
  Future<String> onSubmit(Map<String, dynamic> fieldValues);

  List<String> getStepTitles();
  List<Field> getField(int index);
  Future<void> formRefresh(RxInt current);

  Future<void> fetchDynamicData(RxMap<String, dynamic> fieldValues) async {}
}
