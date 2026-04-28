import 'package:flutter/material.dart';
import 'dart:math';

class CircleProgressPainter extends CustomPainter {
  final double progress;
  final Color backgroundColor;
  final Color progressColor;

  CircleProgressPainter({
    required this.progress,
    this.backgroundColor = const Color(0xFFD7E2E4), // light greyish
    this.progressColor = const Color(0xFF0D5256), // teal
  });

  @override
  void paint(Canvas canvas, Size size) {
    double strokeWidth = 8;
    Offset center = Offset(size.width / 2, size.height / 2);
    double radius = (size.width / 2) - strokeWidth / 2;

    // Background circle
    Paint bgCircle = Paint()
      ..color = backgroundColor
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    canvas.drawCircle(center, radius, bgCircle);

    // Progress arc
    Paint fgCircle = Paint()
      ..color = progressColor
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    double sweepAngle = 2 * pi * progress;

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -pi / 2, // Starting point (top)
      sweepAngle,
      false,
      fgCircle,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
