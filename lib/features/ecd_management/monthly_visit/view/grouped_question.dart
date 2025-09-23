import 'package:ecd/features/ecd_management/monthly_visit/controller/visit_question_form_view_ctrl.dart';
import 'package:ecd/features/ecd_management/monthly_visit/model/visit_list_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class GroupedQuestions extends StatelessWidget {
  List<QuestionModel> questions;
  final bool editable;

  final String ctrlTag;
  late final VisitQuestionFormViewController ctrl;
  GroupedQuestions(
      {super.key,
      required this.questions,
      this.editable = false,
      this.ctrlTag = "GroupedQuestion"}) {
    ctrl = Get.put(VisitQuestionFormViewController(), tag: ctrlTag);
    ctrl.setGroupedValue(questions);
    ctrl.setFormValue(questions);
  }
  final itemGap = 16.0;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      separatorBuilder: (context, index) => SizedBox(height: itemGap),
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: ctrl.grouped.keys.length,
      itemBuilder: (context, index) {
        final category = ctrl.grouped.keys.elementAt(index);
        final items = ctrl.grouped[category]!;

        return Obx(
          () => Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Category Header
              Container(
                width: double.infinity,
                padding:
                    const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  category,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ),

              // List of questions under category
              ...items.map((q) {
                final response = ctrl.responses
                        .where((e) => e.id == q.id)
                        .isNotEmpty
                    ? ctrl.responses.firstWhere((e) => e.id == q.id).response
                    : q.response;
                // debugPrint("response $response value");
                return Container(
                  padding: const EdgeInsets.all(12),
                  margin: const EdgeInsets.symmetric(vertical: 8),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 6,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Question text
                      Text(
                        q.question,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(height: 12),

                      // Radio buttons
                      Row(
                        children: [
                          Expanded(
                            child: Row(
                              children: [
                                Radio<String>(
                                  value: "Yes",
                                  groupValue: response,
                                  onChanged: editable
                                      ? (val) => ctrl.updateResponse(
                                          q.id!, {"response": val})
                                      : null,
                                ),
                                const Text("Yes"),
                              ],
                            ),
                          ),
                          Expanded(
                            child: Row(
                              children: [
                                Radio<String>(
                                  value: "Partially",
                                  groupValue: response,
                                  onChanged: editable
                                      ? (val) => ctrl.updateResponse(
                                          q.id!, {"response": val})
                                      : null,
                                ),
                                const Text("Partially"),
                              ],
                            ),
                          ),
                          Expanded(
                            child: Row(
                              children: [
                                Radio<String>(
                                  value: "No",
                                  groupValue: response,
                                  onChanged: editable
                                      ? (val) => ctrl.updateResponse(
                                          q.id!, {"response": val})
                                      : null,
                                ),
                                const Text("No"),
                              ],
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 12),

                      // Remark
                      const Text(
                        "Remark",
                        style: TextStyle(fontWeight: FontWeight.w600),
                      ),
                      const SizedBox(height: 6),
                      TextField(
                        controller: ctrl.remarkControllers[q.id],
                        readOnly: !editable,
                        maxLines: 5,
                        onChanged: editable
                            ? (val) => ctrl.updateResponse(
                                  q.id!,
                                  {"remarks": val},
                                )
                            : null,
                        decoration: buildInputDecoration("No remarks provided"),
                      ),

                      const SizedBox(height: 12),

                      // Recommended Action
                      const Text(
                        "Recommended Action",
                        style: TextStyle(fontWeight: FontWeight.w600),
                      ),
                      const SizedBox(height: 6),
                      TextField(
                        controller: ctrl.recommendedActionControllers[q.id],
                        readOnly: !editable,
                        maxLines: 5,
                        onChanged: editable
                            ? (val) => ctrl.updateResponse(
                                  q.id!,
                                  {"recommended_action": val},
                                )
                            : null,
                        decoration: buildInputDecoration(
                            "No recommended action provided"),
                      ),
                    ],
                  ),
                );
              })
            ],
          ),
        );
      },
    );
  }

  InputDecoration buildInputDecoration(String hint) {
    return InputDecoration(
      hintText: hint,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: Colors.grey),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: Colors.blue),
      ),
      disabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: Colors.grey),
      ),
    );
  }

  List<QuestionModel> get getQuestionsValue => ctrl.responses.toList();

  void setValue(List<Map<String, dynamic>> val) {
    // debugPrint("Value is set in grouped Question");
    ctrl.setGroupedValue(val.map((e) => QuestionModel.fromJson(e)).toList());
    // debugPrint("grouped value ${ctrl.grouped.values.toList()[0][0].toJson()}");
    ctrl.setFormValue(val.map((e) => QuestionModel.fromJson(e)).toList());
  }
}
