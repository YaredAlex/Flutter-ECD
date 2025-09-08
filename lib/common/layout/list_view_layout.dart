import 'package:ecd/common/app_bar/app_bar_search.dart';
import 'package:ecd/common/container/sort_filter_container.dart';
import 'package:ecd/features/home/controller/drawer/drawer_controller.dart';
import 'package:ecd/features/home/view/drawer/drawer.dart';
import 'package:ecd/utils/device/colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class ListContentLayout extends StatelessWidget {
  final Widget content;
  final Function(String) onSearch;
  final String title;
  final String tag;
  final Function(BuildContext) showFilter;
  final Function(BuildContext) showSort;
  final Function onCreateNew;
  final String createBtnText;
  ListContentLayout(
      {super.key,
      required this.content,
      required this.onSearch,
      required this.title,
      required this.tag,
      required this.showFilter,
      required this.showSort,
      required this.onCreateNew,
      required this.createBtnText});

  @override
  Widget build(BuildContext context) {
    final drawerController = Get.put(AsideDrawerController(), tag: tag);
    return Scaffold(
      endDrawer: const RightAsideDrawer(),
      key: drawerController.scaffoldKey,
      backgroundColor: CColors.backgroudPrimary,
      appBar: AppBarWithSearch(
        onSearch: onSearch,
        title: title,
        showDrawer: drawerController.openEndDrawer,
      ),
      body: Column(
        children: [
          // Filter box: Sort and Filter buttons
          SortFilterContainer(
            title: title,
            showFilter: showFilter,
            showSort: showSort,
          ),

          const SizedBox(height: 12),

          // List of center cards
          content,
          //Bottom Action
          Container(
            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
            decoration: const BoxDecoration(color: Colors.white),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  onCreateNew();
                },
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(createBtnText),
                    const SizedBox(
                      width: 4,
                    ),
                    const Icon(Iconsax.add)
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
