import 'package:ecd/common/app_bar/app_bar.dart';
import 'package:ecd/common/cliper/custom_cliper.dart';
import 'package:ecd/common/header/header.dart';
import 'package:ecd/features/home/controller/home_controller.dart';
import 'package:ecd/features/home/view/slider_card_section.dart';
import 'package:ecd/utils/device/colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'menu_controller.dart' as custom_menu;
import 'dart:math' as math;

class HomePage extends StatelessWidget {
  HomePage({Key? key}) : super(key: key);

  final homeController = HomeController();

  final List<_FabMenuItem> _menuItems = [
    _FabMenuItem(
        icon: Icons.add, label: "Parenting Session record", onTap: () => {}),
    _FabMenuItem(
        icon: Icons.add, label: "session quality Record", onTap: () => {}),
    _FabMenuItem(
        icon: Icons.qr_code_scanner,
        label: "SHG monthly financial status",
        onTap: () => {}),
    _FabMenuItem(
        icon: Icons.settings,
        label: "SHG meeting minutes Record",
        onTap: () => {}),
  ];

  @override
  Widget build(BuildContext context) {
    final custom_menu.MenuController menu =
        Get.put(custom_menu.MenuController());

    const double fabRight = 24;
    const double fabBottom = 24;
    const double fabSize = 56;

    return Stack(
      children: [
        // === main content ===
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CHeaderSection(
              backgroundColor: CColors.backgroudPrimary,
              childern: [
                CAppBar(
                  showAction: true,
                  isLoading: false,
                ),
              ],
            ),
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
                                style: Theme.of(context).textTheme.bodyMedium),
                            const SizedBox(height: 8),
                            Text("Abebe Tesfaye",
                                style:
                                    Theme.of(context).textTheme.headlineLarge),
                          ],
                        ),
                      ),
                    ),
                    ListView.separated(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: homeController.sections.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 16),
                      itemBuilder: (context, index) {
                        final element = homeController.sections[index];
                        final items = element["items"] as List;
                        return SlideCardSection(
                          title: element['title'].toString(),
                          description: element['description'].toString(),
                          items: items
                              .map((e) => SlideCardItem(
                                  icon: e['icon'] as IconData,
                                  title: e['title']))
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

        // === backdrop: uses animation value for opacity, closes menu on tap ===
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

        // === vertical floating menu (anchored above main FAB) ===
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

        // === main FAB ===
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
    );
  }

  Widget _buildOptionButton(BuildContext context, _FabMenuItem item,
      custom_menu.MenuController menu) {
    return GestureDetector(
      onTap: () {
        // close the menu, then call action
        menu.close();
        Future.microtask(item.onTap);
      },
      child: Material(
        color: Theme.of(context).cardColor,
        elevation: 6,
        shape: const CircleBorder(),
        child: Container(
          width: 56,
          height: 56,
          alignment: Alignment.center,
          child: Tooltip(message: item.label, child: Icon(item.icon, size: 26)),
        ),
      ),
    );
  }
}

class _FabMenuItem {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  const _FabMenuItem(
      {required this.icon, required this.label, required this.onTap});
}
