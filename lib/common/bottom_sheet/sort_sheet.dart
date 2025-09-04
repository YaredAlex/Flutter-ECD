import 'package:flutter/material.dart';
import 'package:get/get.dart';

enum SortBy { date, alphabet }

enum OrderBy { ascending, descending }

class SortOptions {
  final SortBy sortBy;
  final OrderBy orderBy;

  SortOptions({required this.sortBy, required this.orderBy});
}

Future<SortOptions?> showSortBottomSheet(BuildContext context,
    {SortOptions? initial}) {
  final sortBy = (initial?.sortBy ?? SortBy.date).obs;
  final orderBy = (initial?.orderBy ?? OrderBy.ascending).obs;

  return Get.bottomSheet<SortOptions>(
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
            "Sort",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),

          // Sort By
          const Align(
            alignment: Alignment.centerLeft,
            child: Text("Sort By",
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
          ),
          Obx(() => Column(
                children: [
                  RadioListTile<SortBy>(
                    title: const Text("Date"),
                    value: SortBy.date,
                    groupValue: sortBy.value,
                    onChanged: (val) => sortBy.value = val!,
                  ),
                  RadioListTile<SortBy>(
                    title: const Text("Alphabet"),
                    value: SortBy.alphabet,
                    groupValue: sortBy.value,
                    onChanged: (val) => sortBy.value = val!,
                  ),
                ],
              )),

          const SizedBox(height: 12),

          // Order By
          const Align(
            alignment: Alignment.centerLeft,
            child: Text("Order",
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
          ),
          Obx(() => Column(
                children: [
                  RadioListTile<OrderBy>(
                    title: const Text("Ascending"),
                    value: OrderBy.ascending,
                    groupValue: orderBy.value,
                    onChanged: (val) => orderBy.value = val!,
                  ),
                  RadioListTile<OrderBy>(
                    title: const Text("Descending"),
                    value: OrderBy.descending,
                    groupValue: orderBy.value,
                    onChanged: (val) => orderBy.value = val!,
                  ),
                ],
              )),

          const SizedBox(height: 16),

          // Action buttons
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
                    Get.back(
                      result: SortOptions(
                        sortBy: sortBy.value,
                        orderBy: orderBy.value,
                      ),
                    );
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
