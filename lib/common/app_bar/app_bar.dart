import 'package:ecd/utils/device/colors.dart';
import 'package:ecd/utils/device/size.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class CAppBar extends StatelessWidget implements PreferredSizeWidget {
  CAppBar({
    super.key,
    this.leading,
    this.title,
    this.actions,
    this.showLeading = true,
    this.isLoading = false,
    this.showGreeting = false,
    this.showAction = false,
  });
  final Widget? leading;
  final String? title;
  final List<Widget>? actions;
  final bool showLeading;
  final bool isLoading;
  final bool showGreeting;
  final bool showAction;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: CSizes.itemSpacing),
      child: AppBar(
        scrolledUnderElevation: 0,
        backgroundColor: Colors.transparent,
        toolbarHeight: showAction ? kToolbarHeight : kToolbarHeight,
        centerTitle: showGreeting ? false : true,
        automaticallyImplyLeading: true,
        leadingWidth: 40,
        // leading: _buildLeadingMenu(context),
        iconTheme: IconThemeData(color: CColors.primary),
        actions: showAction ? _buildDefaultActions(context) : actions,
      ),
    );
  }

  Widget? _buildLeadingMenu(BuildContext context) {
    if (leading != null) {
      return leading;
    } else if (showLeading) {
      return IconButton(
        visualDensity: VisualDensity.compact,
        padding: EdgeInsets.zero,
        icon: const Icon(
          Iconsax.menu_1,
          size: 28,
        ),
        onPressed: () {
          Scaffold.of(context).openDrawer();
        },
      );
    }
    return null;
  }

  Widget? _buildLeading(BuildContext context) {
    if (leading != null) {
      return leading;
    } else if (showLeading) {
      return IconButton(
        padding: EdgeInsets.zero,
        visualDensity: VisualDensity.compact,
        onPressed: () {},
        icon: const Icon(Iconsax.home2),
      );
    }
    return null;
  }

  List<Widget> _buildDefaultActions(BuildContext context) {
    return [
      CircularIconWrapper(
        icon: IconButton(
          visualDensity: VisualDensity.compact,
          padding: EdgeInsets.all(8),
          icon: const Icon(
            Iconsax.menu_1,
            size: 24,
          ),
          onPressed: () {},
        ),
      ),
      SizedBox(
        width: 16,
      ),
      CircularIconWrapper(
        icon: IconButton(
          visualDensity: VisualDensity.compact,
          padding: EdgeInsets.all(8),
          icon: const Icon(
            Iconsax.notification,
            size: 24,
          ),
          onPressed: () {},
        ),
      )
    ];
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}

class CircularIconWrapper extends StatelessWidget {
  const CircularIconWrapper({super.key, required this.icon});
  final Widget icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: CColors.primary, width: 1),
      ),
      child: icon,
    );
  }
}
