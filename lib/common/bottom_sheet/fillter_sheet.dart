import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:dropdown_button2/dropdown_button2.dart';

class FilterField {
  final String label;
  final List<String> options;
  String? selected;

  FilterField({required this.label, required this.options, this.selected});
}

Future<List<FilterField>?> showFilterBottomSheet(
  BuildContext context, {
  required List<FilterField> fields,
}) {
  // Wrap fields in obs for reactivity
  final RxList<FilterField> filterFields = fields.obs;

  return Get.bottomSheet<List<FilterField>>(
    Container(
      padding: const EdgeInsets.all(16),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text(
            "Filter",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),

          // Dynamic dropdowns
          Expanded(
            child: Obx(
              () => ListView.separated(
                shrinkWrap: true,
                itemCount: filterFields.length,
                separatorBuilder: (_, __) => const SizedBox(height: 12),
                itemBuilder: (context, index) {
                  final field = filterFields[index];
                  return DropdownButtonFormField2<String>(
                    decoration: InputDecoration(
                      labelText: field.label,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    isExpanded: true,
                    value: field.selected,
                    items: field.options
                        .map((item) => DropdownMenuItem<String>(
                              value: item,
                              child: Text(item),
                            ))
                        .toList(),
                    onChanged: (val) {
                      filterFields[index] = FilterField(
                          label: field.label,
                          options: field.options,
                          selected: val);
                    },
                  );
                },
              ),
            ),
          ),

          const SizedBox(height: 16),

          // Buttons
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () => Get.back(result: null),
                  child: const Text("Cancel"),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton(
                  onPressed: () {
                    Get.back(result: filterFields.toList());
                  },
                  child: const Text("Apply"),
                ),
              ),
            ],
          ),
        ],
      ),
    ),
  );
}
