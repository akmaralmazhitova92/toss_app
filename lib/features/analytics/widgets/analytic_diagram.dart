import 'dart:math' as math;

import 'package:flutter/material.dart';

class AnalyticDiagram extends CustomPainter {
  final double percentage1;
  final double percentage2;
  final Color color1;
  final Color color2;
  final int? selectedSection; 

  AnalyticDiagram({
    required this.percentage1,
    required this.percentage2,
    required this.color1,
    required this.color2,
    this.selectedSection = 0,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = math.min(size.width, size.height) / 2;
    final rect = Rect.fromCircle(center: center, radius: radius);

    final startAngle = -math.pi / 2;
    final sweepAngle1 = 2 * math.pi * percentage1;
    final sweepAngle2 = 2 * math.pi * percentage2;
    final gapAngle = 0.05;

    final paint1 = Paint()
      ..color = color1
      ..style = PaintingStyle.stroke
      ..strokeWidth = selectedSection == 1 ? 30.0 : 20.0;
    canvas.drawArc(rect, startAngle, sweepAngle1 - gapAngle, false, paint1);

    final paint2 = Paint()
      ..color = color2
      ..style = PaintingStyle.stroke
      ..strokeWidth = selectedSection == 2 ? 30.0 : 20.0; 
    canvas.drawArc(rect, startAngle + sweepAngle1, sweepAngle2 - gapAngle, false, paint2);
  }

  @override
  bool shouldRepaint(covariant AnalyticDiagram oldDelegate) {
    return oldDelegate.percentage1 != percentage1 ||
           oldDelegate.percentage2 != percentage2 ||
           oldDelegate.selectedSection != selectedSection;
  }
}