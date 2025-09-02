import 'package:ecd/common/app_bar/app_bar.dart';
import 'package:ecd/common/cliper/custom_cliper.dart';
import 'package:ecd/common/header/header.dart';
import 'package:ecd/common/icon/icon_wrappe.dart';
import 'package:ecd/common/icons/logo/logo.dart';
import 'package:ecd/features/home/controller/drawer/drawer_controller.dart';
import 'package:ecd/features/home/controller/home_controller.dart';
import 'package:ecd/features/home/view/drawer/drawer.dart';
import 'package:ecd/features/home/view/home/slider_card_section.dart';
import 'package:ecd/utils/device/colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import '../../controller/menu_controller.dart' as custom_menu;
import 'dart:math' as math;

class HomePage extends StatelessWidget {
  HomePage({Key? key}) : super(key: key);

  final homeController = Get.put(HomeController());
  final drawerController = Get.find<AsideDrawerController>();
  //floating action quick access
  final List<FabMenuItem> _menuItems = [
    FabMenuItem(
        icon: Icons.add, label: "Parenting Session record", onTap: () => {}),
    FabMenuItem(
        icon: Icons.add, label: "session quality Record", onTap: () => {}),
    FabMenuItem(
        icon: Iconsax.wallet1,
        label: "SHG monthly financial status",
        onTap: () => {}),
    FabMenuItem(
        icon: Iconsax.people,
        label: "SHG meeting minutes Record",
        onTap: () => {}),
  ];
  //Drawer list of action navigation
  static final List<Map<String, dynamic>> modules = [
    {
      'title': 'Home',
      'icon': Iconsax.home,
    },
    {
      'title': 'ECD Management',
      'icon': Iconsax.shop,
      'subs': ['Center Administration', 'Child Profile', 'Monthly Visits'],
    },
    {
      'title': 'Parenting Session',
      'icon': Iconsax.profile_2user,
      'subs': [
        'Facilitators',
        'Parenting Groups',
        'Sessions',
        'Sessions Quality'
      ],
    },
    {
      'title': 'SHG Management',
      'icon': Iconsax.people,
      'subs': ['SHG Administration', '', ''],
    },
  ];

  @override
  Widget build(BuildContext context) {
    final custom_menu.MenuController menu =
        Get.put(custom_menu.MenuController());

    const double fabRight = 24;
    const double fabBottom = 24;
    const double fabSize = 56;

    return Scaffold(
      endDrawer: RightAsideDrawer(modules: modules),
      key: drawerController.scaffoldKey,
      body: Stack(
        children: [
          // === Top Section ===
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CHeaderSection(
                backgroundColor: CColors.backgroudPrimary,
                childern: [
                  CAppBar(
                    leading: LogoWidget.smallLogo(),
                    height: 10,
                    actions: [
                      CircularIconWrapper(
                        icon: IconButton(
                          visualDensity: VisualDensity.compact,
                          padding: const EdgeInsets.all(8),
                          icon: const Icon(
                            Iconsax.menu_1,
                            size: 24,
                          ),
                          onPressed: () {
                            drawerController.openEndDrawer();
                          },
                        ),
                      ),
                      const SizedBox(
                        width: 16,
                      ),
                      CircularIconWrapper(
                        icon: IconButton(
                          visualDensity: VisualDensity.compact,
                          padding: const EdgeInsets.all(8),
                          icon: const Icon(
                            Iconsax.notification,
                            size: 24,
                          ),
                          onPressed: () {},
                        ),
                      ),
                      const SizedBox(
                        width: 16,
                      )
                    ],
                  ),
                ],
              ),
              //
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      ClipPath(
                        clipper: CCustomClipperShape(radius: 30),
                        child: Container(
                          decoration: const BoxDecoration(
                              color: CColors.backgroudPrimary),
                          padding: const EdgeInsets.fromLTRB(20, 0, 20, 64),
                          width: double.infinity,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text("Welcome!",
                                  style:
                                      Theme.of(context).textTheme.bodyMedium),
                              const SizedBox(height: 8),
                              Text("Abebe Tesfaye",
                                  style: Theme.of(context)
                                      .textTheme
                                      .headlineLarge),
                            ],
                          ),
                        ),
                      ),
                      //Administration links
                      ListView.separated(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: homeController.sections.length,
                        separatorBuilder: (context, index) =>
                            const SizedBox(height: 16),
                        itemBuilder: (context, index) {
                          final element = homeController.sections[index];
                          final items = element["items"] as List;
                          return SlideCardSection(
                            title: element['title'].toString(),
                            description: element['description'].toString(),
                            items: items
                                .map(
                                  (e) => SlideCardItem(
                                      icon: e['icon'] as IconData,
                                      title: e['title'],
                                      onTap: e['onTap']),
                                )
                                .toList(),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              )
            ],
          ),

          // animation value for opacity, closes menu on tap
          AnimatedBuilder(
            animation: menu.animation,
            builder: (context, _) {
              final val = menu.animation.value;
              if (val == 0) return const SizedBox.shrink();
              return GestureDetector(
                onTap: menu.toggle,
                child: Container(
                  color: Colors.black.withOpacity(0.35 * val),
                ),
              );
            },
          ),

          // Vertical floating menu (anchored above main FAB)
          Positioned(
            right: fabRight,
            bottom: fabBottom + fabSize + 12,
            child: SizedBox(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: List.generate(_menuItems.length, (index) {
                  // stagger intervals for each item
                  final start = (index * 0.08).clamp(0.0, 1.0);
                  final end = (0.6 + index * 0.08).clamp(0.0, 1.0);
                  final animation = CurvedAnimation(
                    parent: menu.animation,
                    curve: Interval(start, end, curve: Curves.easeOutBack),
                  );

                  // Build each option button with translation and fade
                  return AnimatedBuilder(
                    animation: animation,
                    builder: (context, child) {
                      final value = animation.value;
                      final offsetY = (1 - value) * 24;
                      return Opacity(
                        opacity: math.min(1, value),
                        child: Transform.translate(
                          offset: Offset(0, offsetY),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(vertical: 6.0),
                            child: _buildOptionButton(
                                context, _menuItems[index], menu),
                          ),
                        ),
                      );
                    },
                  );
                }).reversed.toList(),
              ),
            ),
          ),

          // main FAB (Floating Action Button)
          Positioned(
            right: fabRight,
            bottom: fabBottom,
            child: FloatingActionButton(
              shape: const CircleBorder(),
              foregroundColor: Colors.white,
              onPressed: menu.toggle,
              backgroundColor: CColors.primary,
              child: AnimatedBuilder(
                animation: menu.animation,
                builder: (context, _) {
                  // rotate as it opens
                  final angle = menu.animation.value * 0.5 * math.pi;
                  return Transform.rotate(
                    angle: angle,
                    child: Icon(menu.isOpen.value ? Iconsax.add : Iconsax.add),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOptionButton(
      BuildContext context, FabMenuItem item, custom_menu.MenuController menu) {
    return Material(
      color: Colors.white,
      elevation: 6,
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(100),
          side: const BorderSide(color: CColors.primary, width: 1.0)),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () {
          // close the menu, then call action
          menu.close();
          Future.microtask(item.onTap);
        },
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              // prefix icon
              Icon(
                item.icon,
                size: 20,
                color: CColors.primary,
              ),
              const SizedBox(width: 8),
              // label
              Text(
                item.label,
                style: Theme.of(context)
                    .textTheme
                    .bodyMedium
                    ?.copyWith(color: CColors.primary),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class FabMenuItem {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  const FabMenuItem(
      {required this.icon, required this.label, required this.onTap});
}
