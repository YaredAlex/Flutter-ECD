import 'package:ecd/common/bottom_sheet/fillter_sheet.dart';
import 'package:ecd/common/dialog/confirmation.dart';
import 'package:ecd/common/dialog/loading_dialog.dart';
import 'package:ecd/features/ecd_management/monthly_visit/model/visit_list_model.dart';
import 'package:ecd/utils/mixin_consumer/base_list_controller.dart';
import 'package:ecd/utils/snackbar/api_error.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class VisitDetailController extends BaseListController<QuestionModel> {
  final VisitModel visitModel;
  VisitDetailController({required this.visitModel});

  @override
  void onInit() {
    super.onInit();
    initializeData();
  }

  @override
  String get storageKey => "ECD Monthly Visit ${visitModel.docName}";

  @override
  String get docType => "ECD Monthly Visit";

  @override
  List<QuestionModel> convert(List<Map<String, dynamic>> data) {
    return data.map((json) => QuestionModel.fromJson(json)).toList();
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
        Map<String, dynamic> rawData =
            await fetchSingleDocData(name: visitModel.docName);
        // debugPrint("fetch result is $rawData");
        List<dynamic> questions = rawData['data']['questions'];
        res = questions.map((e) => Map<String, dynamic>.from(e)).toList();
        //setting visitModel.question to populate for editing
        visitModel.questions =
            res.map((e) => QuestionModel.fromJson(e)).toList();
        saveDocData(res);
      }
    } catch (e) {
      showApiError(e);
      debugPrint("Error fetching visit detail data: $e");
    } finally {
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

  @override
  Future<void> reload() async {
    isLoading.value = true;
    try {
      Map<String, dynamic> rawFields =
          await fetchSingleDocData(name: visitModel.docName);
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
  bool matchesQuery(QuestionModel item, String query) {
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
