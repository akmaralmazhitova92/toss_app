import 'package:flutter/material.dart';
import 'package:toss_app/core/constants/app_colors.dart';
import 'package:toss_app/core/constants/app_text_styles.dart';
import 'package:toss_app/core/constants/toss_result.dart';
import 'package:toss_app/features/analytics/widgets/circular_diagram.dart';
import 'package:toss_app/features/analytics/widgets/data_card.dart';
import 'package:toss_app/features/history/data/transaction_model.dart';

class SpentsSection extends StatefulWidget {
  final List<TransactionModel> transactions;

  const SpentsSection({super.key, required this.transactions});

  @override
  State<SpentsSection> createState() => _SpentsSectionState();
}

class _SpentsSectionState extends State<SpentsSection> {
  int _selectedSpentsSection = 0;

  @override
  Widget build(BuildContext context) {
    final spentAmount = widget.transactions
        .where((t) => t.userChoice == TossResult.buy)
        .fold(0.0, (sum, item) => sum + (double.tryParse(item.price) ?? 0.0));
    final savedAmount = widget.transactions
        .where((t) => t.userChoice == TossResult.dontBuy)
        .fold(0.0, (sum, item) => sum + (double.tryParse(item.price) ?? 0.0));
    final total = spentAmount + savedAmount;
    final spentPercentage = total == 0 ? 0.0 : spentAmount / total;
    final savedPercentage = total == 0 ? 0.0 : savedAmount / total;

    String centerTextTitle = '';
    String centerTextValue = '';
    if (_selectedSpentsSection == 1) {
      centerTextValue = '\$${savedAmount.toStringAsFixed(2)}';
    } else if (_selectedSpentsSection == 2) {
      centerTextValue = '\$${spentAmount.toStringAsFixed(2)}';
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Spents:', style: AppTextStyles.title1Bold),
        const SizedBox(height: 16),
        CircularDiagram(
          selectedSection: _selectedSpentsSection,
          onSectionTapped: (section) {
            setState(() {
              _selectedSpentsSection = section;
            });
          },
          percentage1: savedPercentage,
          percentage2: spentPercentage,
          text1: '${(savedPercentage * 100).round()}%',
          text2: '${(spentPercentage * 100).round()}%',
          centerTextValue: centerTextValue,
          centerTextTitle: centerTextTitle,
          color1: AppColors.gr,
          color2: AppColors.orange,
        ),
        const SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            DataCard(
              title: 'Saved',
              value: '\$${savedAmount.toStringAsFixed(2)}',
              percentage: savedPercentage,
              valueColor: AppColors.gr,
              isSelected: _selectedSpentsSection == 1,
            ),
            const SizedBox(width: 16),
            DataCard(
              title: 'Spent',
              value: '-\$${spentAmount.toStringAsFixed(2)}',
              percentage: spentPercentage,
              valueColor: AppColors.orange,
              isSelected: _selectedSpentsSection == 2,
            ),
          ],
        ),
      ],
    );
  }
}