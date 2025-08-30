import 'package:ecd/utils/device/colors.dart';
import 'package:flutter/material.dart';

class SlideCardSection extends StatelessWidget {
  final String title;
  final String description;
  final List<SlideCardItem> items;

  const SlideCardSection({
    Key? key,
    required this.title,
    required this.description,
    required this.items,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Title
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Text(
            title,
            style: Theme.of(context).textTheme.bodyLarge,
          ),
        ),
        const SizedBox(height: 6),

        // Description
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Text(
            description,
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ),
        const SizedBox(height: 16),

        // Horizontal scroll cards
        SizedBox(
          height: 140,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.fromLTRB(20, 2, 20, 2),
            itemCount: items.length,
            separatorBuilder: (_, __) => const SizedBox(width: 16),
            itemBuilder: (context, index) {
              final item = items[index];
              return Container(
                // margin: const EdgeInsets.fromLTRB(0, 0, 0, 4),
                width: 174,
                decoration: BoxDecoration(
                  color: Theme.of(context).cardColor,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: const [
                    BoxShadow(
                      color: Color(0x1A000000),
                      offset: Offset(0, 0),
                      blurRadius: 5,
                      spreadRadius: 0,
                    ),
                  ],
                ),
                padding: const EdgeInsets.all(16),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CircleAvatar(
                      radius: 20,
                      backgroundColor: CColors.primary100,
                      child: Icon(
                        item.icon,
                        size: 24,
                        color: CColors.primary,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      item.title,
                      style: Theme.of(context).textTheme.titleMedium,
                      textAlign: TextAlign.start,
                      maxLines: 2,
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

class SlideCardItem {
  final IconData icon;
  final String title;

  SlideCardItem({required this.icon, required this.title});
}
