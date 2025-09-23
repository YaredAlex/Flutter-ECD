import 'package:ecd/common/abstact_base/form_content.dart';
import 'package:ecd/features/ecd_management/monthly_visit/model/visit_list_model.dart';
import 'package:ecd/features/ecd_management/monthly_visit/view/grouped_question.dart';
import 'package:flutter/material.dart';

class VisitQuestionFormView extends FormValueView {
  final String fname;
  late List<QuestionModel> questions;
  late final GroupedQuestions gq;
  VisitQuestionFormView({
    required this.fname,
    required List<Map<String, dynamic>> items,
    required QuestionModel Function(Map<String, dynamic>) fromJson,
  }) {
    questions = items.map((val) => fromJson(val)).toList();
    gq = GroupedQuestions(
      questions: questions,
      editable: true,
      ctrlTag: "visitQuestionFormView",
    );
  }
  final itemGap = 16.0;
  @override
  Widget buildView(BuildContext context) {
    return gq.build(context);
  }

  @override
  List<Map<String, dynamic>> getValue() {
    return gq.getQuestionsValue.map((e) => e.toJson()).toList();
    // return ctrl.responses.map((e) => e.toJson()).toList();
  }

  @override
  int getLength() {
    return questions.length;
  }

  @override
  String get fieldName => fname;

  @override
  void setValue(List<Map<String, dynamic>> val) {
    gq.setValue(val);
  }
}
