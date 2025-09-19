import 'package:ecd/common/abstact_base/form_content.dart';
import 'package:ecd/features/ecd_management/monthly_visit/model/visit_list_model.dart';
import 'package:ecd/features/ecd_management/monthly_visit/view/grouped_question.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';

class VisitQuestion extends FormValueView {
  List<QuestionModel> questions = [];
  final String fname;
  GroupedQuestions? gq;
  VisitQuestion({
    required this.fname,
    required List<Map<String, dynamic>> items,
    required QuestionModel Function(Map<String, dynamic>) fromJson,
  }) {
    questions = items.map((val) => fromJson(val)).toList();
  }

  @override
  Widget buildView(BuildContext context) {
    gq = GroupedQuestions(
      questions: questions,
      editable: true,
    );
    return gq!.build(context);
  }

  @override
  List<Map<String, dynamic>> getValue() {
    return gq!.getQuestionsValue.map((e) => e.toJson()).toList();
  }

  @override
  int getLength() {
    return questions.length;
  }

  @override
  String get fieldName => fname;

  @override
  void setValue(List<Map<String, dynamic>> val) {
    questions = val.map((e) => QuestionModel.fromJson(e)).toList();
  }
}
