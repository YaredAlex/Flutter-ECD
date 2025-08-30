import 'package:flutter/material.dart';

class CCustomClipperShape extends CustomClipper<Path> {
  final double radius;
  CCustomClipperShape({this.radius = 50});
  @override
  Path getClip(Size size) {
    var path = Path();
    path.lineTo(0, size.height);
    var controlPoint1 = Offset(0, size.height - radius);
    var endPoint1 = Offset(radius, size.height - radius);
    path.quadraticBezierTo(
        controlPoint1.dx, controlPoint1.dy, endPoint1.dx, endPoint1.dy);
    var controlPoint2 = Offset(0, size.height - radius);
    var endPoint2 = Offset(size.width - radius, size.height - radius);
    path.quadraticBezierTo(
        controlPoint2.dx, controlPoint2.dy, endPoint2.dx, endPoint2.dy);
    var controlPoint3 = Offset(size.width, size.height - radius);
    var endPoint3 = Offset(size.width, size.height);
    path.quadraticBezierTo(
        controlPoint3.dx, controlPoint3.dy, endPoint3.dx, endPoint3.dy);

    path.lineTo(size.width, 0);
    path.close();

    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) {
    return true;
  }
}

class CCustomClipperTop extends CustomClipper<Path> {
  final double radius;
  CCustomClipperTop({this.radius = 50});

  @override
  Path getClip(Size size) {
    var path = Path();

    // Start at the top-left corner (0, radius)
    path.lineTo(0, radius);

    // First curve for the top-left corner
    var controlPoint1 = Offset(0, 0);
    var endPoint1 = Offset(radius, 0);
    path.quadraticBezierTo(
        controlPoint1.dx, controlPoint1.dy, endPoint1.dx, endPoint1.dy);

    // Line across the top
    path.lineTo(size.width - radius, 0);

    // Second curve for the top-right corner
    var controlPoint2 = Offset(size.width, 0);
    var endPoint2 = Offset(size.width, radius);
    path.quadraticBezierTo(
        controlPoint2.dx, controlPoint2.dy, endPoint2.dx, endPoint2.dy);

    // Line to the bottom-right corner
    path.lineTo(size.width, size.height);

    // Line to the bottom-left corner
    path.lineTo(0, size.height);

    path.close();

    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => true;
}
