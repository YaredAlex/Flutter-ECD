import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class SortFilterContainer extends StatelessWidget {
  const SortFilterContainer({
    super.key,
    required this.title,
    required this.showFilter,
    required this.showSort,
  });
  final String title;
  final Function(BuildContext) showFilter;
  final Function(BuildContext) showSort;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(child: Text("$title")),
          OutlinedButton.icon(
            onPressed: () {
              showSort(context);
            },
            style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 12),
                side: BorderSide(
                  color: Colors.grey.shade200,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(4),
                )),
            icon: const Icon(Icons.sort_rounded, size: 18),
            label: const Text('Sort'),
          ),
          const SizedBox(width: 12),
          OutlinedButton.icon(
            onPressed: () {
              showFilter(context);
            },
            icon: const Icon(Iconsax.setting_4, size: 18),
            label: const Text('Filter'),
            style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 12),
                side: BorderSide(color: Colors.grey.shade200),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(4),
                )),
          ),
        ],
      ),
    );
  }
}
