import 'package:ecd/common/bottom_sheet/fillter_sheet.dart';
import 'package:ecd/common/dialog/confirmation.dart';
import 'package:ecd/common/dialog/loading_dialog.dart';
import 'package:ecd/features/ecd_management/attendance_tracking/model/attendance_model.dart';
import 'package:ecd/utils/mixin_consumer/base_list_controller.dart';
import 'package:ecd/utils/snackbar/api_error.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AttendanceDetailController
    extends BaseListController<ChildAttendanceModel> {
  final AttendanceModel attendanceModel;
  AttendanceDetailController({required this.attendanceModel});

  @override
  void onInit() {
    super.onInit();
    initializeData();
  }

  @override
  String get storageKey => "Attendance Tracking ${attendanceModel.docName}";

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
        Map<String, dynamic> rawFields =
            await fetchSingleDocData(name: attendanceModel.docName);
        List<dynamic> childData = rawFields['data']['child'];
        res = childData.map((e) => Map<String, dynamic>.from(e)).toList();
        //setting attendaceModel.child for editing purpose
        attendanceModel.child = res.map((e) {
          return ChildAttendanceModel.fromJson(e);
        }).toList();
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

  @override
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
      Map<String, dynamic> rawFields =
          await fetchSingleDocData(name: attendanceModel.docName);
      List<dynamic> childData = rawFields['data']['child'];
      List<Map<String, dynamic>> res =
          childData.map((e) => Map<String, dynamic>.from(e)).toList();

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

  @override
  int Function(dynamic a, dynamic b) buildComparator(
      {dynamic sortByDate = true, dynamic ascending = true}) {
    // TODO: implement buildComparator
    throw UnimplementedError();
  }
}
