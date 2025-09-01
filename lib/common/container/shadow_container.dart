import 'package:flutter/material.dart';

class ContainerWithShadow extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;
  const ContainerWithShadow({super.key, required this.child, this.padding});
  @override
  Widget build(BuildContext context) {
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
        padding: padding ?? const EdgeInsets.all(16),
        child: child);
  }
}
