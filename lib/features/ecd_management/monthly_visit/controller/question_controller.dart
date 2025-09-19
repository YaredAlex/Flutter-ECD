import 'package:ecd/features/ecd_management/monthly_visit/model/visit_list_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class QuestionController extends GetxController {
  // Map<questionId, responseMap>
  var responses = <String, Rx<QuestionModel>>{}.obs;

  // Text controllers
  final remarkControllers = <String, TextEditingController>{};
  final recommendedActionControllers = <String, TextEditingController>{};

  void initFormValue(List<QuestionModel> questions) {
    for (var q in questions) {
      if (!responses.containsKey(q.id)) {
        responses[q.id!] = q.obs;
      }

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

  void updateResponse(Rx<QuestionModel> q, Map<String, dynamic> val) {
    debugPrint("Updating response for ${q.value.id} with $val");

    // Update model
    responses[q.value.id!]?.value = q.value.copyWith(val);

    // Keep controllers in sync if necessary
    if (val.containsKey("remark")) {
      remarkControllers[q.value.id!]?.text = val["remark"] ?? "";
    }
    if (val.containsKey("recommended_action")) {
      recommendedActionControllers[q.value.id!]?.text =
          val["recommended_action"] ?? "";
    }

    debugPrint("Current responses: $responses");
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
