import 'package:ecd/common/icons/logo/logo.dart';
import 'package:ecd/features/auth/controller/login/controller.dart';
import 'package:ecd/features/home/controller/drawer/drawer_controller.dart';
import 'package:ecd/utils/device/colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class RightAsideDrawer extends StatelessWidget {
  RightAsideDrawer({
    super.key,
  });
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
  final AuthController authController = Get.find();
  @override
  Widget build(BuildContext context) {
    final drawerController = Get.find<AsideDrawerController>();
    final width = MediaQuery.of(context).size.width * 0.80;

    return Drawer(
      width: width,
      surfaceTintColor: Colors.white,
      child: Column(
        children: [
          Container(
            clipBehavior: Clip.hardEdge,
            decoration: const BoxDecoration(
                borderRadius:
                    BorderRadius.only(bottomRight: Radius.circular(20))),
            child: Stack(
              children: [
                Container(
                  height: 198,
                  width: double.infinity,
                  decoration: const BoxDecoration(
                    color: CColors.primary100,
                  ),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(
                        height: 40,
                      ),
                      LogoWidget.secondaryLogo(),
                      const SizedBox(
                        height: 8,
                      ),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(4, 0, 0, 0),
                        child: Text(
                          "${authController.user.value?['fullName'] ?? authController.user.value?['firstName']}",
                          style: Theme.of(context).textTheme.headlineLarge,
                        ),
                      ),
                      Container(
                        margin: const EdgeInsets.fromLTRB(4, 0, 0, 0),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 2),
                        decoration: BoxDecoration(
                          color: CColors.primary,
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: const Text(
                          'Admin',
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.white,
                          ),
                        ),
                      )
                    ],
                  ),
                ),
                // Three subtle green circles stacked bottom-right of the top section
                Positioned(
                  bottom: -157,
                  right: -157,
                  child: CircleContainer(314),
                ),
                Positioned(
                  bottom: -157 * 0.8,
                  right: -157 * 0.8,
                  child: CircleContainer(314 * 0.8),
                ),
                Positioned(
                  bottom: -157 * 0.6,
                  right: -157 * 0.6,
                  child: CircleContainer(314 * 0.6),
                ),
              ],
            ),
          ),

          // navigation
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: modules.length,
              separatorBuilder: (_, __) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                final module = modules[index];
                return Obx(() {
                  final expanded =
                      Get.find<AsideDrawerController>().expandedIndex.value ==
                          index;
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // main module container with shadow
                      InkWell(
                        onTap: () => Get.find<AsideDrawerController>()
                            .toggleExpand(index),
                        borderRadius: BorderRadius.circular(12),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 16, vertical: 16),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.06),
                                blurRadius: 8,
                                offset: const Offset(0, 3),
                              )
                            ],
                          ),
                          child: Row(
                            children: [
                              Icon(module['icon'] as IconData, size: 24),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Text(
                                  module['title'] as String,
                                  style:
                                      Theme.of(context).textTheme.titleMedium,
                                ),
                              ),
                              AnimatedRotation(
                                duration: const Duration(milliseconds: 200),
                                turns: expanded ? 0.5 : 0.0,
                                child: const Icon(Icons.keyboard_arrow_down),
                              ),
                            ],
                          ),
                        ),
                      ),
                      // sub-navigation list
                      if (expanded && module.containsKey('subs'))
                        Padding(
                          padding: const EdgeInsets.only(left: 8, top: 8),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              for (var sub in (module['subs'] as List<String>))
                                TextButton(
                                  style: TextButton.styleFrom(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 12, vertical: 6),
                                    alignment: Alignment.centerLeft,
                                  ),
                                  onPressed: () {
                                    Get.find<AsideDrawerController>()
                                        .selectSubnav({
                                      'module': module['title'],
                                      'sub': sub,
                                    });
                                    // example: show snackbar and close drawer
                                    Get.snackbar(
                                        'Navigate', '${module['title']} → $sub',
                                        snackPosition: SnackPosition.BOTTOM);
                                    Get.find<AsideDrawerController>()
                                        .closeEndDrawer();
                                  },
                                  child: Text(sub),
                                ),
                            ],
                          ),
                        ),
                    ],
                  );
                });
              },
            ),
          ),
          // footer
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12),
            child: Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    style: ButtonStyle(
                      side: MaterialStateProperty.all(
                        const BorderSide(width: 1, color: CColors.stateError),
                      ),
                    ),
                    onPressed: () {
                      authController.logout();
                    },
                    child: Text('Logout',
                        style: Theme.of(context)
                            .textTheme
                            .titleMedium
                            ?.copyWith(color: CColors.stateError)),
                  ),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }

  // helper to draw subtle green circles (used in top section)
  Widget CircleContainer(double size) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: CColors.primary200.withAlpha(45),
        shape: BoxShape.circle,
      ),
    );
  }
}
