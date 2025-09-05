import 'package:ecd/common/app_bar/app_bar.dart';
import 'package:ecd/common/container/shadow_container.dart';
import 'package:ecd/utils/device/colors.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class CenterDetail extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: CColors.backgroudPrimary,
      appBar: CAppBar(
        backgroundColor: CColors.primary100,
        showLeading: true,
        title: "SunShine ECD Center",
        titleTextStyle: Theme.of(context).textTheme.headlineSmall?.copyWith(),
        height: 30,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          //Center name and address
          Container(
              padding: const EdgeInsets.symmetric(vertical: 16),
              decoration: const BoxDecoration(color: CColors.primary100),
              child: ListTile(
                leading: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: const BoxDecoration(
                      shape: BoxShape.circle, color: Colors.white),
                  child: const Icon(
                    Iconsax.shop,
                    color: CColors.primary,
                    size: 32,
                  ),
                ),
                title: Text(
                  "SunShine ECD Center",
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                subtitle: const Row(children: [
                  Icon(
                    Iconsax.location,
                    size: 16,
                    color: CColors.primary200,
                  ),
                  Text("Addis Ababa, Woreda 03, Kebele")
                ]),
              )),

          Expanded(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    //Title
                    Text(
                      "Center Detail",
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    const CenterDetailCard(
                      icon: Iconsax.happyemoji,
                      label: "Number of Children",
                      data: "20",
                    ),
                    const CenterDetailCard(
                      icon: Iconsax.calendar,
                      label: "Start Date",
                      data: "Jan 20 2025",
                    ),
                    const CenterDetailCard(
                      icon: Iconsax.user,
                      label: "Facilitator",
                      data: "Abebe Kebede",
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    Text(
                      "Photo Gallery",
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    //Photo Gallery showing in grid manner calculating number of column for displaying 116x129 image
                    GridView.builder(
                      shrinkWrap: true, // Important for embedding inside scroll
                      physics:
                          const NeverScrollableScrollPhysics(), // disable GridView scroll
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 3,
                        mainAxisSpacing: 10,
                        crossAxisSpacing: 10,
                        childAspectRatio: 116 / 129, // keeps image ratio
                      ),
                      itemCount: 4,
                      itemBuilder: (context, index) {
                        return ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child:
                              const ContainerWithShadow(child: Text("image")),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),

          Container(
            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
            decoration: const BoxDecoration(color: Colors.white),
            child: Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                      onPressed: () {},
                      child: const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [Text("Edit Center"), Icon(Iconsax.edit)],
                      )),
                ),
                const SizedBox(
                  width: 8,
                ),
                Expanded(
                  child: OutlinedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                          side: const BorderSide(
                              color: CColors.stateError, width: 1)),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "Delete Center",
                            style: Theme.of(context)
                                .textTheme
                                .bodyLarge
                                ?.copyWith(color: CColors.stateError),
                          ),
                          const Icon(
                            Iconsax.trash,
                            color: CColors.stateError,
                          )
                        ],
                      )),
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}

class CenterDetailCard extends StatelessWidget {
  const CenterDetailCard({
    super.key,
    required this.icon,
    required this.label,
    required this.data,
  });
  final IconData icon;
  final String label;
  final String data;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Container(
          decoration: BoxDecoration(
              color: Colors.white, borderRadius: BorderRadius.circular(10)),
          padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 2),
          child: ListTile(
            leading: Icon(
              icon,
              size: 32,
              color: CColors.primary,
            ),
            title: Text(
              label,
              style: Theme.of(context).textTheme.bodySmall,
            ),
            subtitle: Text(
              data,
              style: Theme.of(context).textTheme.titleMedium,
            ),
          )),
    );
  }
}
