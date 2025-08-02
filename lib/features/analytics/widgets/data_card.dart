import 'package:flutter/material.dart';
import 'package:toss_app/core/constants/app_colors.dart';
import 'package:toss_app/core/constants/app_text_styles.dart';

class DataCard extends StatelessWidget {
  final String title;
  final String value;
  final double percentage;
  final Color valueColor;
  final String? subTitle;
  final bool isSelected;

  const DataCard({
    super.key,
    required this.title,
    required this.value,
    required this.percentage,
    required this.valueColor,
    this.subTitle,
    required this.isSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: AppColors.card,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: isSelected ? AppColors.white : AppColors.card,
            width: isSelected ? 2.0 : 0.0,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  title,
                  style: AppTextStyles.footNote.copyWith(color: AppColors.gray),
                ),
                Text(
                  '${(percentage * 100).round()}%',
                  style: AppTextStyles.footNote.copyWith(color: AppColors.gray),
                ),
              ],
            ),
            Row(
              children: [
                Text(
                  value,
                  style: AppTextStyles.callout.copyWith(color: valueColor),
                ),
                if (subTitle != null && subTitle!.isNotEmpty) ...[
                  const SizedBox(width: 10),
                  Text(
                    subTitle!,
                    style: AppTextStyles.footNote.copyWith(color: AppColors.gray),
                  ),
                ],
              ],
            ),
            const SizedBox(height: 4),
          ],
        ),
      ),
    );
  }
}