import 'package:ecd/common/bottom_sheet/fillter_sheet.dart';
import 'package:ecd/common/dialog/confirmation.dart';
import 'package:ecd/common/dialog/loading_dialog.dart';
import 'package:ecd/features/parenting_sessions/sessions/model/session_model.dart';
import 'package:ecd/utils/mixin_consumer/base_list_controller.dart';
import 'package:ecd/utils/snackbar/api_error.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SessionDetailController extends BaseListController<ParticipantModel> {
  final ParentingSessionModel sessionModel;
  SessionDetailController({required this.sessionModel});

  @override
  void onInit() {
    super.onInit();
    initializeData();
  }

  @override
  String get storageKey => "Parenting Sessions ${sessionModel.docName}";

  @override
  String get docType => "Parenting Sessions";

  // Map<childId, isChecked>
  final checkedParticipant = <String, bool>{}.obs;

  void toggleCheck(String childId) {
    checkedParticipant[childId] = !(checkedParticipant[childId] ?? false);
  }

  bool isChecked(String childId) {
    return checkedParticipant[childId] ?? false;
  }

  List<String> get selectedChildren => checkedParticipant.entries
      .where((e) => e.value)
      .map((e) => e.key)
      .toList();

  @override
  List<ParticipantModel> convert(List<Map<String, dynamic>> data) {
    return data.map((json) => ParticipantModel.fromJson(json)).toList();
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
            await fetchSingleDocData(name: sessionModel.docName);
        List<dynamic> participantData = rawFields['data']['participants'];
        debugPrint("participant data $participantData");
        res = participantData.map((e) => Map<String, dynamic>.from(e)).toList();
        //setting attendaceModel.child for editing purpose
        sessionModel.participants = res.map((e) {
          return ParticipantModel.fromJson(e);
        }).toList();
        saveDocData(res);
      }
    } catch (e) {
      showApiError(e);
    } finally {
      for (var element in data) {
        checkedParticipant[element.id] = false;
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
          await fetchSingleDocData(name: sessionModel.docName);
      List<dynamic> participantData = rawFields['data']['participants'];
      List<Map<String, dynamic>> res =
          participantData.map((e) => Map<String, dynamic>.from(e)).toList();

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
  bool matchesQuery(ParticipantModel item, String query) {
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
