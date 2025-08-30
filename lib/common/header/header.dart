import 'package:ecd/common/cliper/custom_cliper.dart';
import 'package:ecd/utils/device/colors.dart';
import 'package:flutter/material.dart';

class CHeaderSection extends StatelessWidget {
  const CHeaderSection({
    super.key,
    this.height,
    required this.childern,
    this.curveRadius = 20,
    this.backgroundColor = CColors.primary100,
  });

  final double? height;
  final List<Widget> childern;
  final double curveRadius;
  final Color backgroundColor;
  @override
  Widget build(BuildContext context) {
    return ClipPath(
      clipper: CCustomClipperShape(radius: 0),
      child: Container(
        height: height,
        padding: const EdgeInsets.fromLTRB(0, 0, 0, 20),
        decoration: const BoxDecoration(color: CColors.backgroudPrimary),
        child: Stack(
          children: [
            Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: childern),
          ],
        ),
      ),
    );
  }
}

class CircularContainer extends StatelessWidget {
  const CircularContainer({
    super.key,
    this.radius = 200,
    this.bgColor,
  });
  final double radius;
  final Color? bgColor;
  @override
  Widget build(BuildContext context) {
    return Container(
      height: radius,
      width: radius,
      decoration: BoxDecoration(
        color: bgColor != null
            ? bgColor
            : const Color.fromARGB(255, 255, 255, 255).withOpacity(0.05),
        borderRadius: BorderRadius.circular(500),
      ),
    );
  }
}
