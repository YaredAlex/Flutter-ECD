import 'package:ecd/features/ecd_management/monthly_visit/model/visit_list_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class VisitQuestionFormViewController extends GetxController {
  // Map<questionId, responseMap>
  var responses = <QuestionModel>[].obs;
  // Text controllers
  final remarkControllers = <String, TextEditingController>{};
  final recommendedActionControllers = <String, TextEditingController>{};
  final Map<String, List<QuestionModel>> grouped = {};

  void setFormValue(List<QuestionModel> questions) {
    responses.value = questions;
    for (var q in questions) {
      // Initialize controllers only once
      remarkControllers.putIfAbsent(
        q.id!,
        () => TextEditingController(text: q.remarks ?? ""),
      );
      recommendedActionControllers.putIfAbsent(
        q.id!,
        () => TextEditingController(text: q.recommendedAction ?? ""),
      );
    }
  }

  void setGroupedValue(List<QuestionModel> questions) {
    grouped.clear();
    for (var q in questions) {
      grouped.putIfAbsent(q.category, () => []).add(q);
    }
  }

  void updateResponse(String id, Map<String, dynamic> val) {
    // Update model
    responses.value = responses.map((e) {
      if (e.id == id) {
        return e.copyWith(val);
      }
      return e;
    }).toList();
    // Keep controllers in sync if necessary
    if (val.containsKey("remark")) {
      remarkControllers[id]?.text = val["remark"] ?? "";
    }
    if (val.containsKey("recommended_action")) {
      recommendedActionControllers[id]?.text = val["recommended_action"] ?? "";
    }
  }

  @override
  void onClose() {
    // Dispose controllers to prevent memory leaks
    for (var c in remarkControllers.values) {
      c.dispose();
    }
    for (var c in recommendedActionControllers.values) {
      c.dispose();
    }
    super.onClose();
  }
}
