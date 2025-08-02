import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:toss_app/core/constants/app_colors.dart';
import 'package:toss_app/core/constants/app_text_styles.dart';
import 'package:toss_app/features/analytics/widgets/analytic_diagram.dart';

class CircularDiagram extends StatelessWidget {
  final double percentage1;
  final double percentage2;
  final String text1;
  final String text2;
  final String centerTextValue;
  final String centerTextTitle;
  final Color color1;
  final Color color2;
  final int selectedSection;
  final ValueChanged<int> onSectionTapped;

  const CircularDiagram({
    super.key,
    required this.percentage1,
    required this.percentage2,
    required this.text1,
    required this.text2,
    required this.centerTextValue,
    required this.centerTextTitle,
    required this.color1,
    required this.color2,
    required this.selectedSection,
    required this.onSectionTapped,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (details) {
        final center = const Offset(125, 125);
        final touchPosition = details.localPosition;
        final dx = touchPosition.dx - center.dx;
        final dy = touchPosition.dy - center.dy;
        final angle = math.atan2(dy, dx);
        final normalizedAngle = (angle + math.pi / 2 + 2 * math.pi) % (2 * math.pi);
        final endAngle1 = 2 * math.pi * percentage1;

        if (normalizedAngle >= 0 && normalizedAngle < endAngle1) {
          onSectionTapped(1);
        } else {
          onSectionTapped(2);
        }
      },
      child: Center(
        child: Stack(
          alignment: Alignment.center,
          children: [
            SizedBox(
              width: 250,
              height: 250,
              child: CustomPaint(
                painter: AnalyticDiagram(
                  percentage1: percentage1,
                  percentage2: percentage2,
                  color1: color1,
                  color2: color2,
                  selectedSection: selectedSection,
                ),
              ),
            ),
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  centerTextValue,
                  textAlign: TextAlign.center,
                  style: AppTextStyles.title1Bold,
                ),
                const SizedBox(height: 5),
                Text(
                  centerTextTitle,
                  textAlign: TextAlign.center,
                  style: AppTextStyles.footNote,
                ),
              ],
            ),
            _buildPercentageLabel(
              percentage: percentage1,
              text: text1,
              color: AppColors.card,
              isFirstSection: true,
            ),
            _buildPercentageLabel(
              percentage: percentage2,
              text: text2,
              color: AppColors.card,
              isFirstSection: false,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPercentageLabel({
    required double percentage,
    required String text,
    required Color color,
    required bool isFirstSection,
  }) {
    const double radius = 125;
    const double textRadius = 80;
    final startAngle = -math.pi / 2;
    double angle;

    if (isFirstSection) {
      angle = startAngle + (math.pi * percentage);
    } else {
      angle = startAngle + (2 * math.pi * (percentage + percentage1));
    }

    final x = textRadius * math.cos(angle);
    final y = textRadius * math.sin(angle);

    return Positioned(
      left: x + radius - (text.length * 4),
      top: y + radius - 10,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Text(text, style: AppTextStyles.subHeadline),
      ),
    );
  }
}