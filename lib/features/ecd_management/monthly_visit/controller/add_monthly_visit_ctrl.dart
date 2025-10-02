import 'package:ecd/common/abstact_base/base_form_controller.dart';
import 'package:ecd/common/form/view/photo_form.dart';
import 'package:ecd/common/popups/popup_service.dart';
import 'package:ecd/features/ecd_management/monthly_visit/controller/edit_monthly_visit.dart';
import 'package:ecd/features/ecd_management/monthly_visit/model/visit_list_model.dart';
import 'package:ecd/features/ecd_management/monthly_visit/model/visit_question_form_view.dart';
import 'package:ecd/utils/parser/field.dart';
import 'package:ecd/utils/services/api_service.dart';
import 'package:ecd/utils/snackbar/api_error.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AddMonthlyVisitController extends BaseFormController {
  MonthlyVisitEdit? visitEdit;
  AddMonthlyVisitController({this.visitEdit}) {
    baseEdit = visitEdit;
    init();
  }

  @override
  void editTabs(List<List<dynamic>> tabs) {
    //removing the summary tab
    tabs.removeAt(tabs.length - 1);
    //need to be removed
    stepTitles.removeAt(stepTitles.length - 1);
  }

  @override
  String get docType => "ECD Monthly Visit";

  @override
  String get storageKey => "ECD Monthly Visit Form";

  @override
  Future<void> fetchDynamicData(dynamic fieldValues) async {
    if (fieldValues.containsKey("template") &&
        fieldValues["template"] != null) {
      isLoading.value = true;
      String template = fieldValues["template"].value;
      try {
        Map<String, dynamic> res = await ApiService()
            .get("/resource/Visit Template/$template", params: {
          "fields": '["*"]',
        });
        // debugPrint("fetch result is $res");
        List<dynamic> categories = res['data']['categories'];
        categories = categories
            .map((e) => Map<String, dynamic>.from(e))
            .map((e) => e['category'].toString())
            .toList();
        //fetch questions from categories
        // debugPrint("Data => categories $categories");
        List<List<Map<String, dynamic>>> questions = [];
        for (var cat in categories) {
          Map<String, dynamic> res = await ApiService()
              .get("/resource/Visit Indicator Category/$cat", params: {
            "fields": '["*"]',
          });
          List<dynamic> catQuestions = res['data']['questions'];
          questions.add([
            ...catQuestions.map((e) {
              e['category'] = cat;
              return Map<String, dynamic>.from(e);
            }).toList()
          ]);
        }
        String fieldName =
            tabs[1].isNotEmpty ? (tabs[1][1] as Field).fieldname : "questions";
        // debugPrint("Data => questions $questions");
        VisitQuestionFormView visitQuestionFormView = VisitQuestionFormView(
            fname: fieldName,
            items: questions.expand((e) => e).toList(),
            fromJson: QuestionModel.fromJson);
        // debugPrint("${VisitQuestionFormView.questions}");
        //setting tabs
        if (fieldValues is RxMap<String, dynamic>) {
          setTabsVal(
              index: 1, val: <VisitQuestionFormView>[visitQuestionFormView]);
        }
      } catch (e) {
        showApiError("$e");
        debugPrint("Error fetching monthly visit question data: $e");
      } finally {
        isLoading.value = false;
      }
    }
  }

  @override
  Future<String> onSubmit(Map<String, dynamic> fieldValues) async {
    try {
      // Map<String, dynamic> values = fieldValues.map(
      //     (key, value) => MapEntry(key, value is Rx ? value.value : value));

      // for (String key in values.keys) {
      //   if (values[key] is FormValueView) {
      //     values[key] = (values[key] as FormValueView).getValue();
      //   }
      // }
      // debugPrint("Submitting values: $values");
      // final res = await ApiService().post("/resource/$docType", data: values);
      if (baseEdit == null) {
        await submitFormWithFile(fieldValues);
      } else {
        await updateFormWithFile(baseEdit!.getId, fieldValues);
      }
      await PopupService.showSuccess(
        title: "Saved",
        message:
            "Monthly Visit ${baseEdit == null ? "saved" : "edited"} success",
      );
      return "success";
    } catch (e) {
      debugPrint.printError(info: "$e");
      rethrow;
    } finally {}
  }

  fetchPhotoForm(dynamic fieldValues, int index) async {
    List<dynamic> photoTab = [];

    if (fieldValues is RxMap<String, dynamic>) {
      String fieldName =
          tabs[2].isNotEmpty ? (tabs[2][1] as Field).fieldname : "photos";
      photoTab = [
        PhotoForm(
          fname: fieldName,
          initialImages: [],
        )
      ];
    }

    if (photoTab.isNotEmpty) {
      setTabsVal(index: index, val: photoTab);
    }
  }

  @override
  void populateTabs(int index, dynamic fieldValues) async {
    if (index == 1) await fetchDynamicData(fieldValues);
    if (index == 2) await fetchPhotoForm(fieldValues, index);
    return;
  }
}
