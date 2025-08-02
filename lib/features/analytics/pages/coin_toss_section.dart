import 'package:flutter/material.dart';
import 'package:toss_app/core/constants/app_colors.dart';
import 'package:toss_app/core/constants/app_text_styles.dart';
import 'package:toss_app/core/constants/toss_result.dart';
import 'package:toss_app/features/analytics/widgets/circular_diagram.dart';
import 'package:toss_app/features/analytics/widgets/data_card.dart';
import 'package:toss_app/features/history/data/transaction_model.dart';

class CoinTossSection extends StatefulWidget {
  final List<TransactionModel> transactions;

  const CoinTossSection({super.key, required this.transactions});

  @override
  State<CoinTossSection> createState() => _CoinTossSectionState();
}

class _CoinTossSectionState extends State<CoinTossSection> {
  int _selectedTossSection = 0;

  @override
  Widget build(BuildContext context) {
    final buyFlips = widget.transactions.where((t) => t.tossResult == TossResult.buy).length;
    final donTspendFlips = widget.transactions.where((t) => t.tossResult == TossResult.dontBuy).length;
    final totalFlips = widget.transactions.length;
    final dontSpendPercentage = totalFlips == 0 ? 0.0 : donTspendFlips / totalFlips;
    final buyPercentage = totalFlips == 0 ? 0.0 : buyFlips / totalFlips;

    String centerTextTitle = 'Flips';
    String centerTextValue = '$totalFlips';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Coin Toss Results:', style: AppTextStyles.title1Bold),
        const SizedBox(height: 16),
        CircularDiagram(
          selectedSection: _selectedTossSection,
          onSectionTapped: (section) {
            setState(() {
              _selectedTossSection = section;
            });
          },
          percentage1: dontSpendPercentage,
          percentage2: buyPercentage,
          text1: '${(dontSpendPercentage * 100).round()}%',
          text2: '${(buyPercentage * 100).round()}%',
          centerTextValue: centerTextValue,
          centerTextTitle: centerTextTitle,
          color1: AppColors.orange,
          color2: AppColors.gr,
        ),
        const SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            DataCard(
              title: "Don't spend",
              value: '$donTspendFlips',
              percentage: dontSpendPercentage,
              valueColor: AppColors.orange,
              subTitle: 'Flips',
              isSelected: _selectedTossSection == 1,
            ),
            const SizedBox(width: 16),
            DataCard(
              title: 'Buy',
              value: '$buyFlips',
              percentage: buyPercentage,
              valueColor: AppColors.gr,
              subTitle: 'Flips',
              isSelected: _selectedTossSection == 2,
            ),
          ],
        ),
      ],
    );
  }
}