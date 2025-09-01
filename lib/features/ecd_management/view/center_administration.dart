import 'package:ecd/common/app_bar/app_bar.dart';
import 'package:ecd/utils/device/colors.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class CenterAdministration extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CAppBar(
        backgroundColor: CColors.primary,
        centerWidget: const TextField(
          decoration: InputDecoration(
            hintText: 'Search...',
            border: OutlineInputBorder(),
            suffixIcon: Icon(Iconsax.search_favorite),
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
              debugPrint("Opend");
            },
          )
        ],
      ),
      body: Column(
        children: [
          //list of Center cards
        ],
      ),
    );
  }
}
