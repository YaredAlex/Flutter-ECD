import 'package:ecd/common/dialog/confirmation.dart';
import 'package:ecd/common/form/controller/any_form_controller.dart';
import 'package:ecd/utils/mixins/document_loader_mixin.dart';
import 'package:ecd/utils/mixins/field_storage_mixin.dart';
import 'package:ecd/utils/mixins/serializer/field_serializer_mixin.dart';
import 'package:ecd/utils/mixins/tab_creation_mixin.dart';
import 'package:ecd/utils/parser/field.dart';
import 'package:ecd/utils/snackbar/api_error.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

abstract class BaseAttendanceController<T> extends AnyFormController
    with
        FieldStorageMixin,
        TabCreationMixin,
        DocumentLoaderMixin,
        FieldSerializerMixin {
  List<List<Field>> tabs = [];
  List<String> stepTitles = [];
  RxBool isSelectAll = false.obs;
  RxList<T> data = <T>[].obs;
  Widget buildAttendanceCard(T item);
  Widget buildAttendanceHeader();

  final checkedItem = <String, bool>{}.obs;

  void toggleCheck(String id);

  bool isChecked(String id) {
    return checkedItem[id] ?? false;
  }

  String getId(T item);

  List<String> get selectedItem =>
      checkedItem.entries.where((e) => e.value).map((e) => e.key).toList();

  void toggleAll(bool? value);

  Future<void> init(String docType) async {
    // removeFormStorage();
    isLoading.value = true;
    try {
      if (await hasData()) {
        await initializeForm(docType);
      } else {
        await fetchForm();
        await initializeForm(docType);
      }
    } catch (e) {
      showApiError(e);
    } finally {
      isLoading.value = false;
      isReady.value = true;
    }
  }

  Future<void> fetchForm() async {
    List<Map<String, dynamic>> jsonData = await fetchDocMetaData();
    List<Field> fields = await fromJsonToListWithOptionsFetch(jsonData);
    await saveForm(fields);
  }

  /// Load a stored form and create tabs + step titles.
  Future<void> initializeForm(String docType) async {
    List<Field> fields = await loadFormStorage();
    TabsWithStepTitle tabsWithStepTitle = getTabsWithStepTitle(fields);
    tabs = tabsWithStepTitle.tabs;
    stepTitles = tabsWithStepTitle.stepTitles;
  }

  @override
  List<Field> getField(int index) => tabs[0];

  List<T> get attendanceList => data.cast<T>().toList();

  @override
  List<String> getStepTitles() => stepTitles;

  Future<List<T>> populateData(RxMap<String, dynamic> fieldValues);

  @override
  Future<void> formRefresh(RxInt current) async {
    final res = await showConfirmationDialog();
    if (!res) return;
    isLoading.value = true;
    try {
      //fetchForm also saves form
      await fetchForm();
      // debugPrint("form fetched");
      initializeForm(docType);
      current.value = 0;
    } catch (e) {
      isLoading.value = false;
      showApiError(e);
    } finally {
      isLoading.value = false;
    }
  }
}
