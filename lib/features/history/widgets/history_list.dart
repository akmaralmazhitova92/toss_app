import 'package:flutter/material.dart';
import 'package:toss_app/core/constants/app_colors.dart';
import 'package:toss_app/core/constants/app_text_styles.dart';
import 'package:toss_app/core/constants/toss_result.dart';
import 'package:intl/intl.dart';
import 'package:toss_app/features/history/data/transaction_model.dart';
import 'package:toss_app/features/history/pages/spin_info_page.dart';

class HistoryList extends StatelessWidget {
  final String price;
  final String description;
  final TossResult result; 
  final TossResult userChoice;
  final DateTime date;
  final TransactionModel transaction;

  const HistoryList({
    super.key,
    required this.price,
    required this.description,
    required this.result,
    required this.date,
    required this.userChoice,
    required this.transaction,
  });

  @override
  Widget build(BuildContext context) {
    String getIconPath(TossResult result, TossResult userChoice) {
    if (result == TossResult.buy) {
      if (userChoice == TossResult.dontBuy) {
        return 'assets/images/green_delete.png';
      } else {
        return 'assets/images/small_yes.png';
      }
    } else {
      return 'assets/images/small_delete.png';
    }
  }

  final String iconPath = getIconPath(result, userChoice);
    Color resultTextColor = userChoice == TossResult.buy
        ? AppColors.gr
        : AppColors.orange;

    return GestureDetector(
        onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => SpinInfoPage(transaction: transaction),
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 2.0),
        padding: const EdgeInsets.all(16.0),
        decoration: BoxDecoration(
          color: AppColors.card,
          borderRadius: BorderRadius.circular(12.0),
          border: Border.all(
            color: AppColors.card,
            width: 0.5,
          ),
        ),
        child: Column(
          children: [
            Row(
              children: [
                Image.asset(iconPath, height: 24, width: 24),
                const SizedBox(width: 12),
                Expanded(
                  flex: 2,
                  child: Text(
                    '\$ $price',
                    style: AppTextStyles.title2.copyWith(color: AppColors.white),
                  ),
                ),
                const SizedBox(width: 20),
                Text(
                  userChoice == TossResult.buy ? 'Bought' : "Dodn't Buy",
                  style: AppTextStyles.headlineRegular.copyWith(
                    color: resultTextColor, 
                
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    description,
                    style: AppTextStyles.footNote.copyWith(color: AppColors.gray2),
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                  ),
                ),
                const SizedBox(width: 20),
                Text(
                  DateFormat('dd-MM-yyyy').format(date),
                  style: AppTextStyles.footNote.copyWith(color: AppColors.gray2),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}