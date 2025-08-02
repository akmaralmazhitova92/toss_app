import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:toss_app/core/companents/custom_app_bar.dart';
import 'package:toss_app/core/companents/custom_next_button.dart';
import 'package:toss_app/core/constants/app_colors.dart';
import 'package:toss_app/core/constants/app_text_styles.dart';
import 'package:toss_app/features/analytics/pages/coin_toss_section.dart';
import 'package:toss_app/features/analytics/pages/spents_section.dart';
import 'package:toss_app/features/analytics/widgets/period_button.dart';
import 'package:toss_app/features/history/data/transaction_model.dart';
import 'package:toss_app/features/history/logic/transaction_provider.dart';
import 'package:toss_app/features/main/pages/main_page.dart';

class AnalyticsPage extends StatefulWidget {
  const AnalyticsPage({super.key});

  @override
  _AnalyticsPageState createState() => _AnalyticsPageState();
}

class _AnalyticsPageState extends State<AnalyticsPage> {
  String _selectedPeriod = 'Week';

  List<TransactionModel> _getFilteredTransactions(
    List<TransactionModel> allTransactions,
  ) {
    final now = DateTime.now();
    DateTime startDate;

    switch (_selectedPeriod) {
      case 'Week':
        startDate = now.subtract(const Duration(days: 7));
        break;
      case 'Month':
        startDate = now.subtract(const Duration(days: 30));
        break;
      case '3 months':
        startDate = now.subtract(const Duration(days: 90));
        break;
      default:
        startDate = DateTime(2000);
    }

    return allTransactions.where((t) => t.date.isAfter(startDate)).toList();
  }

  @override
  Widget build(BuildContext context) {
    final transactionProvider = Provider.of<TransactionProvider>(context);
    final allTransactions = transactionProvider.transactions;
    final filteredTransactions = _getFilteredTransactions(allTransactions);

    return Scaffold(
      appBar: const CustomAppBar(title: 'Analytics'),
      body: filteredTransactions.isEmpty
          ? _buildEmptyState(context)
          : SingleChildScrollView(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  PeriodButton(
                    selectedPeriod: _selectedPeriod,
                    onPeriodChanged: (newPeriod) {
                      setState(() {
                        _selectedPeriod = newPeriod;
                      });
                    },
                  ),
                  const SizedBox(height: 24),
                  SpentsSection(
                    transactions: filteredTransactions,
                  ),
                  const SizedBox(height: 24),
                  CoinTossSection(
                    transactions: filteredTransactions,
                  ),
                ],
              ),
            ),
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Image.asset('assets/images/question.png', height: 200),
            const SizedBox(height: 30),
            const Text('Empty here', style: AppTextStyles.title1Bold),
            const SizedBox(height: 10),
            Text(
              'Tap to spin and make a decision!',
              textAlign: TextAlign.center,
              style: AppTextStyles.subHeadline.copyWith(
                color: AppColors.gray,
              ),
            ),
            const SizedBox(height: 40),
            CustomNextButton(
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const MainPage(),
                  ),
                );
              },
              text: 'Toss a Coin!',
            ),
          ],
        ),
      ),
    );
  }
}