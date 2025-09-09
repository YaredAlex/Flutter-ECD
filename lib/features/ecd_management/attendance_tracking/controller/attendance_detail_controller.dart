import 'package:ecd/common/bottom_sheet/fillter_sheet.dart';
import 'package:ecd/common/dialog/confirmation.dart';
import 'package:ecd/common/dialog/loading_dialog.dart';
import 'package:ecd/features/ecd_management/attendance_tracking/model/attendace_model.dart';
import 'package:ecd/utils/mixin_consumer/base_list_controller.dart';
import 'package:ecd/utils/snackbar/api_error.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AttendanceDetailController
    extends BaseListController<ChildAttendanceModel> {
  final String id;
  AttendanceDetailController({required this.id});

  @override
  void onInit() {
    super.onInit();
    initializeData();
  }

  @override
  String get storageKey => "Attendance Tracking $id";

  @override
  String get docType => "Attendance Tracking";

  // Map<childId, isChecked>
  final checkedChildren = <String, bool>{}.obs;

  void toggleCheck(String childId) {
    checkedChildren[childId] = !(checkedChildren[childId] ?? false);
  }

  bool isChecked(String childId) {
    return checkedChildren[childId] ?? false;
  }

  List<String> get selectedChildren =>
      checkedChildren.entries.where((e) => e.value).map((e) => e.key).toList();

  @override
  List<ChildAttendanceModel> convert(List<Map<String, dynamic>> data) {
    return data.map((json) => ChildAttendanceModel.fromJson(json)).toList();
  }

  @override
  Future<List<Map<String, dynamic>>> getData() async {
    isLoading.value = true;
    List<Map<String, dynamic>> res = [];
    try {
      await removeFormStorage();
      bool hasStoredData = await hasData();
      if (hasStoredData) {
        res = await loadDocDataStorage();
      } else {
        res = await fetchSingleDocData(name: this.id);
        debugPrint("childrens are $res");
        saveDocData(res);
      }
    } catch (e) {
      showApiError(e);
    } finally {
      for (var element in data) {
        checkedChildren[element.id] = false; // initialize all to false
      }
      isLoading.value = false;
    }
    return res;
  }

  Future<void> deleteData(String id) async {
    try {
      showLoadingDialog(message: "Deleting...");
      await deleteDocData(id);
      // success
      hideLoadingDialog();
      Get.snackbar("Success", "Item deleted successfully",
          backgroundColor: Colors.green, colorText: Colors.white);
      await reload();
    } catch (e) {
      hideLoadingDialog();
      showApiError(e);
    }
  }

  Future<void> reload() async {
    isLoading.value = true;
    try {
      List<Map<String, dynamic>> res = await fetchSingleDocData(name: this.id);
      // debugPrint("childrens are $res");
      data.value = convert(res);
      allData = data.toList();
      saveDocData(res);
    } catch (e) {
      showApiError(e);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> refresh() async {
    final confirm = await showConfirmationDialog();
    if (!confirm) return;
    await reload();
  }

  @override
  // TODO: implement getFilterFields
  List<FilterField> get getFilterFields => throw UnimplementedError();

  @override
  bool matchesQuery(ChildAttendanceModel item, String query) {
    // TODO: implement matchesQuery
    throw UnimplementedError();
  }
}
