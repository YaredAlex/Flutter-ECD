import 'package:ecd/common/dialog/confirmation.dart';
import 'package:ecd/common/abstact_base/any_form_controller.dart';
import 'package:ecd/features/ecd_management/attendance_tracking/controller/edit_attendance.dart';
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
  List<List<dynamic>> tabs = [];
  List<String> stepTitles = [];

  Widget buildAttendanceHeader();
  AttendanceEdit? baseEdit;
  final checkedItem = <String, bool>{}.obs;
  void populateTabs(int index, dynamic fieldValues);

  String getId(T item);

  List<String> get selectedItem =>
      checkedItem.entries.where((e) => e.value).map((e) => e.key).toList();

  Future<void> init() async {
    // removeFormStorage();
    isLoading.value = true;
    try {
      if (await hasData()) {
        await initializeForm();
      } else {
        await fetchForm();
        await initializeForm();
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
  Future<void> initializeForm() async {
    List<Field> fields = await loadFormStorage();
    TabsWithStepTitle tabsWithStepTitle = getTabsWithStepTitle(fields);
    tabs = tabsWithStepTitle.tabs;
    stepTitles = tabsWithStepTitle.stepTitles;
  }

  @override
  List<dynamic> getField(int index) => tabs[index];

  @override
  List<String> getStepTitles() => stepTitles;

  Future<List<T>> populateData(RxMap<String, dynamic> fieldValues, int index);

  @override
  Future<void> formRefresh(RxInt current) async {
    final res = await showConfirmationDialog();
    if (!res) return;
    isLoading.value = true;
    try {
      //fetchForm also saves form
      await fetchForm();
      // debugPrint("form fetched");
      initializeForm();
      current.value = 0;
    } catch (e) {
      isLoading.value = false;
      showApiError(e);
    } finally {
      isLoading.value = false;
    }
  }

  void setTabsVal({required int index, required List<dynamic> val}) {
    // debugPrint("before $tabs");
    List<List<dynamic>> newTabs = [];
    for (int i = 0; i < tabs.length; i++) {
      if (i == index) {
        newTabs.add(val);
      } else {
        newTabs.add(tabs[i]);
      }
    }
    tabs = newTabs;
  }
}
