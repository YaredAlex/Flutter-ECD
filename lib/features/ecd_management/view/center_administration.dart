import 'package:ecd/common/app_bar/app_bar.dart';
import 'package:ecd/features/ecd_management/view/center_detail/center_detail.dart';
import 'package:ecd/features/ecd_management/view/create_center/create_center.dart';
import 'package:ecd/utils/device/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class CenterAdministration extends StatelessWidget {
  CenterAdministration({super.key});

  // Mock data — replace with your real model / API data
  final List<Map<String, dynamic>> centers = [
    {
      'title': 'Addis Learning Center',
      'location': 'Kazanchis, Addis Ababa',
      'active': true,
      'onTap': () {
        Get.to(CenterDetail());
      }
    },
    {
      'title': 'Bole Community Center',
      'location': 'Bole, Addis Ababa',
      'active': true,
      'onTap': () {}
    },
    {
      'title': 'Riverside Training Hub',
      'location': 'Gulele, Addis Ababa',
      'active': false,
      'onTap': () {}
    },
    {
      'title': 'Sunrise Day Center',
      'location': 'Arada, Addis Ababa',
      'active': true,
      'onTap': () {}
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: CColors.backgroudPrimary,
      appBar: CAppBar(
        systemOverlayStyle: const SystemUiOverlayStyle(
          statusBarIconBrightness: Brightness.light,
        ),
        showLeading: true,
        iconTheme: const IconThemeData(color: Colors.white),
        actionsIconTheme: const IconThemeData(color: Colors.white),
        height: 40,
        backgroundColor: CColors.primary,
        centerWidget: const TextField(
          decoration: InputDecoration(
            filled: true,
            fillColor: Colors.white,
            hintText: 'Search centers',
            isDense: true,
            border: OutlineInputBorder(),
            suffixIcon: Icon(Iconsax.search_normal_1),
            contentPadding: EdgeInsets.symmetric(vertical: 10, horizontal: 20),
          ),
        ),
        actions: [
          IconButton(
            visualDensity: VisualDensity.compact,
            padding: const EdgeInsets.all(8),
            icon: const Icon(
              Iconsax.menu_1,
              size: 24,
            ),
            onPressed: () {
              debugPrint("Opened");
            },
          )
        ],
      ),
      body: Column(
        children: [
          // Filter box: Sort and Filter buttons
          Container(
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
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () {
                      // TODO: sort action
                      debugPrint('Sort tapped');
                    },
                    icon: const Icon(Icons.sort_rounded, size: 18),
                    label: const Text('Sort'),
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      side: BorderSide(color: Colors.grey.shade200),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () {
                      // TODO: open filter modal
                      debugPrint('Filter tapped');
                    },
                    icon: const Icon(Icons.filter_list, size: 18),
                    label: const Text('Filter'),
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      side: BorderSide(color: Colors.grey.shade200),
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 12),

          // List of center cards
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              itemCount: centers.length,
              separatorBuilder: (_, __) => const SizedBox(height: 12),
              itemBuilder: (context, idx) {
                final center = centers[idx];
                final active = center['active'] as bool? ?? false;

                return Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.04),
                        blurRadius: 8,
                        offset: const Offset(0, 3),
                      )
                    ],
                  ),
                  child: Material(
                    color: Colors.transparent,
                    child: InkWell(
                      borderRadius: BorderRadius.circular(12),
                      onTap: center['onTap'],
                      child: Padding(
                        padding: const EdgeInsets.all(14.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Top row: status chip (left) and delete icon (right)
                            Row(
                              children: [
                                // status chip
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 10, vertical: 6),
                                  decoration: BoxDecoration(
                                    color: active
                                        ? Colors.green.shade50
                                        : Colors.grey.shade100,
                                    borderRadius: BorderRadius.circular(100),
                                  ),
                                  child: Text(
                                    active ? 'Active' : 'Inactive',
                                    style: TextStyle(
                                      color: active
                                          ? Colors.green.shade800
                                          : Colors.grey.shade700,
                                      fontSize: 12,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),

                                const Spacer(),

                                // delete icon with circular border
                                InkWell(
                                  onTap: () {
                                    showDialog(
                                      context: context,
                                      builder: (ctx) => AlertDialog(
                                        title: const Text('Delete center'),
                                        content: Text(
                                            'Delete "${center['title']}"?'),
                                        actions: [
                                          TextButton(
                                            onPressed: () =>
                                                Navigator.of(ctx).pop(),
                                            child: const Text('Cancel'),
                                          ),
                                          TextButton(
                                            onPressed: () {
                                              Navigator.of(ctx).pop();
                                              debugPrint(
                                                  'Deleted ${center['title']}');
                                            },
                                            child: const Text('Delete'),
                                          ),
                                        ],
                                      ),
                                    );
                                  },
                                  borderRadius: BorderRadius.circular(20),
                                  child: Container(
                                    padding: const EdgeInsets.all(6),
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      border:
                                          Border.all(color: CColors.stateError),
                                      color: Colors.white,
                                    ),
                                    child: const Icon(
                                      Iconsax.trash,
                                      size: 18,
                                      color: CColors.stateError,
                                    ),
                                  ),
                                ),
                              ],
                            ),

                            const SizedBox(height: 12),

                            // Title
                            Text(
                              center['title'] as String,
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                              ),
                            ),

                            const SizedBox(height: 8),

                            // Location row
                            Row(
                              children: [
                                const Icon(
                                  Icons.location_on_outlined,
                                  size: 16,
                                  color: Colors.grey,
                                ),
                                const SizedBox(width: 6),
                                Expanded(
                                  child: Text(
                                    center['location'] as String,
                                    style:
                                        TextStyle(color: Colors.grey.shade700),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          //Bottom Action
          Container(
            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
            decoration: const BoxDecoration(color: Colors.white),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Get.to(() => CreateCenter());
                },
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("Create New Center "),
                    SizedBox(
                      width: 4,
                    ),
                    Icon(Iconsax.add)
                  ],
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}
