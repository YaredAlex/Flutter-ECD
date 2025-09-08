import 'package:ecd/common/bottom_sheet/fillter_sheet.dart';
import 'package:ecd/common/bottom_sheet/sort_sheet.dart';
import 'package:ecd/common/dialog/confirmation.dart';
import 'package:ecd/common/dialog/loading_dialog.dart';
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

  BaseListController() {
    initializeData();
  }

  List<T> convert(List<Map<String, dynamic>> data);

  bool matchesQuery(T item, String query);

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
        res = await loadFormStorage();
      } else {
        res = await fetchDocData();
        saveForm(res);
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
      Get.snackbar("Success", "Item deleted successfully",
          backgroundColor: Colors.green, colorText: Colors.white);
    } catch (e) {
      hideLoadingDialog();
      showApiError(e);
    } finally {
      hideLoadingDialog();
      debugPrint("finally is called");
    }
  }

  Future<void> refresh() async {
    final confirm = await showConfirmationDialog();
    if (!confirm) return;

    isLoading.value = true;
    try {
      List<Map<String, dynamic>> res = await fetchDocData();
      // debugPrint("childrens are $res");
      data.value = convert(res);
      allData = data.toList();
      saveForm(res);
    } catch (e) {
      showApiError(e);
    } finally {
      isLoading.value = false;
    }
  }

  void showSort(BuildContext context) async {
    final result = await showSortBottomSheet(
      context,
      initial: SortOptions(sortBy: SortBy.date, orderBy: OrderBy.ascending),
    );

    if (result != null) {
      debugPrint("Sort By: ${result.sortBy}, Order: ${result.orderBy}");
      // Apply sorting here
    }
  }

  void showFilter(BuildContext context) async {
    final result = await showFilterBottomSheet(
      context,
      fields: [
        FilterField(
            label: "Region", options: ["Region 1", "Region 2", "Region 3"]),
        FilterField(label: "Wereda", options: ["Wereda A", "Wereda B"]),
        FilterField(label: "Kebele", options: ["Kebele X", "Kebele Y"]),
        FilterField(label: "Partner", options: ["Partner 1", "Partner 2"]),
        FilterField(label: "Status", options: ["Active", "Inactive"]),
      ],
    );

    if (result != null) {
      for (var f in result) {
        debugPrint("${f.label}: ${f.selected}");
      }
    }
  }
}
