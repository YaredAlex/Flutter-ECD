import 'package:ecd/features/ecd_management/monthly_visit/model/visit_list_model.dart';
import 'package:get/get.dart';

class QuestionController extends GetxController {
  // Map<questionId, responseMap>
  var responses = <String, Map<String, dynamic>>{}.obs;

  void updateResponse(QuestionModel q, Map<String, dynamic> val) {
    responses[q.id!] = {
      "question": q.question,
      "response": val['response'] ?? q.response,
      "recommended_action": val['recommended_action'] ?? q.recommendedAction,
      "remark": val['remark'] ?? q.remarks,
      "category": q.category,
    };
  }
}
