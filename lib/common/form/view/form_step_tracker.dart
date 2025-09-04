import 'package:ecd/utils/device/colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class StepTracker extends StatelessWidget {
  final List<String> titles;
  final int currentIndex;
  final RxList<bool> completed;
  final void Function(int) onTap;

  const StepTracker({
    super.key,
    required this.titles,
    required this.currentIndex,
    required this.completed,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    // Sizes
    const double outerSize = 34;
    const double innerSize = 18;
    const double itemHorizontalPadding = 8;
    const double connectorWidth = 20;

    return SizedBox(
      height: 50 + 8,
      width: double.infinity,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 2),
        child: Row(crossAxisAlignment: CrossAxisAlignment.center, children: [
          if (titles.isEmpty) Container(),
          if (titles.isNotEmpty)
            ...List.generate(titles.length * 2 - 1, (i) {
              // even -> step item, odd -> connector
              if (i.isEven) {
                final idx = i ~/ 2;
                final isActive = idx == currentIndex;
                final isCompleted = completed[idx];

                return Padding(
                  padding:
                      const EdgeInsets.only(right: itemHorizontalPadding / 2),
                  child: GestureDetector(
                    onTap: () => onTap(idx),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // Outer + Inner circle
                        Container(
                          width: outerSize,
                          height: outerSize,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: isActive
                                ? CColors.primary
                                : Colors.grey.shade300,
                            boxShadow: isActive
                                ? [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.06),
                                      blurRadius: 6,
                                      offset: const Offset(0, 3),
                                    )
                                  ]
                                : null,
                          ),
                          child: Center(
                            child: Container(
                              width: innerSize,
                              height: innerSize,
                              decoration: const BoxDecoration(
                                shape: BoxShape.circle,
                                color: Colors.white, // inner always white
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(width: 12),

                        // Label (stacked: step text + title)
                        Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Step ${idx + 1}',
                              style: TextStyle(
                                fontSize: 11,
                                color: Colors.grey.shade600,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: 4),
                            SizedBox(
                              // limit width for long titles to avoid huge items
                              width: 70,
                              child: Text(
                                titles[idx],
                                style: TextStyle(
                                  fontSize: 13,
                                  color: isActive
                                      ? Colors.black
                                      : Colors.grey.shade800,
                                  fontWeight: isActive
                                      ? FontWeight.w700
                                      : FontWeight.w600,
                                ),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              } else {
                // connector between steps
                final leftIdx = (i - 1) ~/ 2;
                final isLeftCompleted = completed[leftIdx];
                final isRightCompleted = completed[leftIdx + 1];
                final connectorActive = isLeftCompleted && isRightCompleted;

                return Padding(
                  padding: const EdgeInsets.only(right: itemHorizontalPadding),
                  child: Center(
                    child: Container(
                      height: 3,
                      width: connectorWidth * 0.8,
                      decoration: BoxDecoration(
                        color: connectorActive
                            ? Colors.green
                            : Colors.grey.shade300,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                  ),
                );
              }
            }),
        ]),
      ),
    );
  }
}
