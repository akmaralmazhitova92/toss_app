import 'package:flutter/material.dart';
import 'package:toss_app/core/constants/app_colors.dart';

class PeriodButton extends StatelessWidget {
  final String selectedPeriod;
  final ValueChanged<String> onPeriodChanged;

  const PeriodButton({
    super.key,
    required this.selectedPeriod,
    required this.onPeriodChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        _buildPeriodButton('Week'),
        _buildPeriodButton('Month'),
        _buildPeriodButton('3 months'),
      ],
    );
  }

  Widget _buildPeriodButton(String period) {
    bool isSelected = selectedPeriod == period;
    return GestureDetector(
      onTap: () => onPeriodChanged(period),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.main : AppColors.disMain,
          borderRadius: BorderRadius.circular(18),
        ),
        child: Text(
          period,
          style: TextStyle(
            color: isSelected ? AppColors.white : AppColors.main,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ),
    );
  }
}