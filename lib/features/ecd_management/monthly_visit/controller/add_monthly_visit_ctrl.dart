import 'package:ecd/common/abstact_base/base_form_controller.dart';
import 'package:ecd/features/ecd_management/monthly_visit/model/visit_list_model.dart';
import 'package:ecd/features/ecd_management/monthly_visit/model/visit_question.dart';
import 'package:ecd/utils/services/api_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AddMonthlyVisitController extends BaseFormController {
  AddMonthlyVisitController() {
    init();
  }

  @override
  String get docType => "ECD Monthly Visit";

  @override
  String get storageKey => "ECD Monthly Visit Form";

  @override
  Future<void> fetchDynamicData(RxMap<String, dynamic> fieldValues) async {
    debugPrint("Field values changed: $fieldValues");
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
          List<dynamic> cat_questions = res['data']['questions'];
          questions.add([
            ...cat_questions.map((e) => Map<String, dynamic>.from(e)).toList()
          ]);
        }
        debugPrint("Data => questions $questions");
        VisitQuestion visitQuestion = VisitQuestion(
            items: questions.expand((e) => e).toList(),
            fromJson: QuestionModel.fromJson);
        debugPrint("${visitQuestion.questions}");
        //setting tabs
        setTabsVal(1, <VisitQuestion>[visitQuestion]);
      } catch (e) {
        debugPrint("Error fetching dynamic data: $e");
      } finally {
        isLoading.value = false;
      }
    }
  }

  void setTabsVal(int index, List<dynamic> val) {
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

  @override
  Future<String> onSubmit(Map<String, dynamic> fieldValues) async {
    try {
      final values = fieldValues.map(
          (key, value) => MapEntry(key, value is Rx ? value.value : value));
      final res = await ApiService().post("/resource/$docType", data: values);
      return "success";
    } catch (e) {
      debugPrint.printError(info: "$e");
      rethrow;
    } finally {}
  }
}
