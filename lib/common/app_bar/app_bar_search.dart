import 'package:ecd/utils/device/colors.dart';
import 'package:ecd/utils/device/size.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:iconsax/iconsax.dart';

class AppBarWithSearch extends StatelessWidget implements PreferredSizeWidget {
  AppBarWithSearch(
      {super.key,
      this.leading,
      this.title,
      this.showLeading = true,
      this.isLoading = false,
      this.showGreeting = false,
      this.height = 40,
      this.titleTextStyle,
      required this.onSearch,
      required this.showDrawer});

  final Widget? leading;
  final String? title;
  final double height;
  final bool showLeading;
  final bool isLoading;
  final bool showGreeting;
  final TextStyle? titleTextStyle;
  final void Function(String query) onSearch;
  final Function showDrawer;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: preferredSize.height,
      child: AppBar(
        titleTextStyle: titleTextStyle,
        backgroundColor: CColors.primary,
        iconTheme: const IconThemeData(color: Colors.white),
        elevation: 0,
        automaticallyImplyLeading: showLeading,
        toolbarHeight: kToolbarHeight + height,
        titleSpacing: 0,
        title: Padding(
          padding: const EdgeInsets.symmetric(horizontal: CSizes.paddingMD),
          child: Row(
            children: [
              if (_buildLeading(context) != null) ...[
                _buildLeading(context)!,
                const SizedBox(width: 8),
              ],
              Expanded(
                child: TextField(
                  decoration: const InputDecoration(
                    filled: true,
                    fillColor: Colors.white,
                    hintText: 'Search...',
                    isDense: true,
                    border: OutlineInputBorder(),
                    suffixIcon: Icon(Iconsax.search_normal_1),
                    contentPadding:
                        EdgeInsets.symmetric(vertical: 10, horizontal: 20),
                  ),
                  onChanged: onSearch,
                ),
              ),
            ],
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
              showDrawer();
              debugPrint("Opened");
            },
          )
        ],
        actionsIconTheme: const IconThemeData(color: Colors.white),
        systemOverlayStyle: const SystemUiOverlayStyle(
          statusBarIconBrightness: Brightness.light,
        ),
      ),
    );
  }

  Widget? _buildLeading(BuildContext context) {
    if (leading != null) {
      return leading;
    }
    return null;
  }

  @override
  Size get preferredSize => Size.fromHeight(kToolbarHeight + height);
}
