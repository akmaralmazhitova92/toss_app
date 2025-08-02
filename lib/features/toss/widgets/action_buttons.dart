import 'package:flutter/material.dart';
import 'package:toss_app/core/companents/custom_next_button.dart';
import 'package:toss_app/core/constants/app_colors.dart';
import 'package:toss_app/core/constants/toss_result.dart';

class ActionButtons extends StatelessWidget {
  final TossResult? selectedAction;
  final ValueChanged<TossResult> onActionSelected;

  const ActionButtons({
    super.key,
    required this.selectedAction,
    required this.onActionSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: CustomNextButton(
            onPressed: () => onActionSelected(TossResult.dontBuy),
            text: "Don't Buy",
            buttonColor: selectedAction == TossResult.dontBuy
                ? AppColors.main
                : AppColors.disMain,
            textColor: selectedAction == TossResult.dontBuy
                ? AppColors.white
                : AppColors.main,
          ),
        ),
        const SizedBox(width: 15),
        Expanded(
          child: CustomNextButton(
            onPressed: () => onActionSelected(TossResult.buy),
            text: "Buy",
            buttonColor: selectedAction == TossResult.buy
                ? AppColors.main
                : AppColors.disMain,
            textColor: selectedAction == TossResult.buy
                ? AppColors.white
                : AppColors.main,
          ),
        ),
      ],
    );
  }
}