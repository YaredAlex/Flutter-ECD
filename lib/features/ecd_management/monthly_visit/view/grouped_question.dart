import 'package:ecd/features/ecd_management/monthly_visit/model/visit_list_model.dart';
import 'package:flutter/material.dart';

class GroupedQuestions extends StatelessWidget {
  final List<QuestionModel> questions;

  const GroupedQuestions({super.key, required this.questions});
  final itemGap = 16.0;
  @override
  Widget build(BuildContext context) {
    final Map<String, List<QuestionModel>> grouped = {};
    for (var q in questions) {
      grouped.putIfAbsent(q.category, () => []).add(q);
    }

    return ListView.separated(
      separatorBuilder: (context, index) => SizedBox(height: itemGap),
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: grouped.keys.length,
      itemBuilder: (context, index) {
        final category = grouped.keys.elementAt(index);
        final items = grouped[category]!;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Category Header
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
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
            ...items.map((q) => Container(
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

                      // Radio buttons: Yes, Partial, No
                      Row(
                        children: [
                          Expanded(
                            child: Row(
                              children: [
                                Radio<String>(
                                  value: "Yes",
                                  groupValue:
                                      q.response, // <- bind to your model
                                  onChanged:
                                      (val) {}, // <- handle change if editable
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
                                  groupValue: q.response,
                                  onChanged: (val) {},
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
                                  groupValue: q.response,
                                  onChanged: (val) {},
                                ),
                                const Text("No"),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),

                      // Remark (readonly)
                      const Text(
                        "Remark",
                        style: TextStyle(fontWeight: FontWeight.w600),
                      ),
                      const SizedBox(height: 6),
                      TextField(
                        controller: TextEditingController(text: q.remarks),
                        readOnly: true,
                        maxLines: 5,
                        decoration: buildInputDecoration("No remarks provided"),
                      ),

                      const SizedBox(height: 12),

                      // Recommended Action (readonly)
                      const Text(
                        "Recommended Action",
                        style: TextStyle(fontWeight: FontWeight.w600),
                      ),
                      const SizedBox(height: 6),
                      TextField(
                        controller:
                            TextEditingController(text: q.recommendedAction),
                        readOnly: true,
                        maxLines: 5,
                        decoration: buildInputDecoration(
                            "No recommended action provided"),
                      )
                    ],
                  ),
                ))
          ],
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
}
