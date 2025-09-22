import 'package:ecd/common/bottom_sheet/fillter_sheet.dart';
import 'package:ecd/common/bottom_sheet/sort_sheet.dart';
import 'package:ecd/common/dialog/confirmation.dart';
import 'package:ecd/common/dialog/loading_dialog.dart';
import 'package:ecd/features/ecd_management/attendance_tracking/controller/attendance_edit.dart';
import 'package:ecd/utils/mixins/document_loader_mixin.dart';
import 'package:ecd/utils/mixins/field_storage_mixin.dart';
import 'package:ecd/utils/snackbar/api_error.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

abstract class BaseListController<T> extends GetxController
    with FieldStorageMixin, DocumentLoaderMixin {
  RxBool isLoading = true.obs;
  RxList<T> data = <T>[].obs;
  List<T> allData = [];
  AttendanceEdit? baseEdit;
  List<T> convert(List<Map<String, dynamic>> data);

  bool matchesQuery(T item, String query);
  List<FilterField> get getFilterFields;
  int Function(dynamic a, dynamic b) buildComparator({
    bool sortByDate = true,
    bool ascending = true,
  });
  void initializeData() async {
    List<Map<String, dynamic>> res = await getData();
    data.value = convert(res);
    allData = data.toList();
  }

  Future<List<Map<String, dynamic>>> getData() async {
    isLoading.value = true;
    List<Map<String, dynamic>> res = [];
    try {
      bool hasStoredData = await hasData();
      if (hasStoredData) {
        res = await loadDocDataStorage();
      } else {
        res = await fetchDocData();
        saveDocData(res);
      }
    } catch (e) {
      showApiError(e);
    } finally {
      isLoading.value = false;
    }
    return res;
  }

  void onSearch(String query) {
    if (query.isEmpty) {
      data.value = allData.toList();
    } else {
      data.value = allData.where((item) => matchesQuery(item, query)).toList();
    }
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
      List<Map<String, dynamic>> res = await fetchDocData();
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

  void showSort(BuildContext context) async {
    final result = await showSortBottomSheet(
      context,
      initial: SortOptions(sortBy: SortBy.date, orderBy: OrderBy.ascending),
    );

    if (result != null) {
      debugPrint("Sort By: ${result.sortBy}, Order: ${result.orderBy}");
      // Sort by date ascending
      if (result.sortBy == SortBy.alphabet &&
          result.orderBy == OrderBy.ascending) {
        data.sort(buildComparator(sortByDate: true, ascending: true));
      }

      // Sort by date descending
      if (result.sortBy == SortBy.alphabet &&
          result.orderBy == OrderBy.descending) {
        data.sort(buildComparator(sortByDate: true, ascending: false));
      }

      // Sort by name ascending
      if (result.sortBy == SortBy.date && result.orderBy == OrderBy.ascending) {
        data.sort(buildComparator(sortByDate: false, ascending: true));
      }

      // Sort by name descending
      if (result.sortBy == SortBy.date &&
          result.orderBy == OrderBy.descending) {
        data.sort(buildComparator(sortByDate: false, ascending: false));
      }
    }
  }

  void showFilter(BuildContext context) async {
    final result =
        await showFilterBottomSheet(context, fields: getFilterFields);

    if (result != null) {
      for (var f in result) {
        debugPrint("${f.label}: ${f.selected}");
      }
    }
  }
}
