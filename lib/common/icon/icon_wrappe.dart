import 'package:ecd/utils/device/colors.dart';
import 'package:flutter/material.dart';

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
