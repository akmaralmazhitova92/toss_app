import 'package:flutter/material.dart';
import 'package:provider/provider.dart'; 
import 'package:toss_app/core/companents/custom_next_button.dart';
import 'package:toss_app/core/constants/app_colors.dart';
import 'package:toss_app/core/constants/app_text_styles.dart';
import 'package:toss_app/core/constants/toss_result.dart';
import 'package:toss_app/features/history/data/transaction_model.dart';
import 'package:toss_app/features/history/logic/transaction_provider.dart'; 
import 'package:toss_app/features/history/pages/edit_spin_info_page.dart';

class SpinInfoPage extends StatelessWidget {
  final TransactionModel transaction;

  const SpinInfoPage({
    super.key,
    required this.transaction,
  });

  @override
  Widget build(BuildContext context) {
    String resultImagePath;
    if (transaction.tossResult == TossResult.buy) {
      resultImagePath = 'assets/images/yes.png';
    } else {
      resultImagePath = 'assets/images/delete.png';
    }

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.bg,
        title: Text('Spin Info', style: AppTextStyles.title3),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: AppColors.main),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Column(
                children: [
                  Text(
                    'Result of the roll:',
                    style: AppTextStyles.headlineRegular.copyWith(color: AppColors.gray),
                  ),
                  const SizedBox(height: 10),
                  Image.asset(resultImagePath, height: 220, width: 220),
                  const SizedBox(height: 20),
                  Text(
                    'Your decision:',
                    style: AppTextStyles.headlineRegular.copyWith(color: AppColors.gray),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    transaction.userChoice == TossResult.buy ? 'Buy!' : "Don't Buy!",
                    style: AppTextStyles.title1Bold.copyWith(
                      color: transaction.userChoice == TossResult.buy ? AppColors.gr : AppColors.orange,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 40),
            Text(
              'Purchase Description',
              style: AppTextStyles.subHeadline.copyWith(color: AppColors.gray),
            ),
            SizedBox(height: 10),
            Container(
              height: 56,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: AppColors.card,
                borderRadius: BorderRadius.circular(18),
              ),
              alignment: Alignment.centerLeft,
              child: Text(
                transaction.description,
                style: AppTextStyles.callout.copyWith(color: AppColors.white),
              ),
            ),
            const SizedBox(height: 20),
            Text(
              'Price',
              style: AppTextStyles.subHeadline.copyWith(color: AppColors.gray),
            ),
            const SizedBox(height: 10),
            Container(
              height: 56,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: AppColors.card,
                borderRadius: BorderRadius.circular(18),
              ),
              alignment: Alignment.centerLeft,
              child: Text(
                '\$ ${transaction.price}',
                style: AppTextStyles.callout.copyWith(color: AppColors.white),
              ),
            ),
            const SizedBox(height: 60),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      showDialog(
                        context: context,
                        builder: (BuildContext context) {
                          return AlertDialog(
                            backgroundColor: AppColors.white,
                            title: const Text('Delete Spin', style: TextStyle(color: AppColors.bg), textAlign: TextAlign.center,),
                            content: const Text(
                              'If you delete this spin you will not be able to restore it back',
                              style: TextStyle(color: AppColors.bg),
                            ),
                            actions: <Widget>[

                              TextButton(
                                onPressed: () {
                                  Navigator.of(context).pop();
                                },
                                child: const Text(
                                  'Cancel',
                                  style: TextStyle(color: AppColors.main),
                                ),
                              ),
                              TextButton(
                                onPressed: () {
                                  final transactionProvider = Provider.of<TransactionProvider>(context, listen: false);
                                  transactionProvider.removeTransaction(transaction);
                                  Navigator.of(context).pop(); 
                                  Navigator.of(context).pop(); 
                                },
                                child: const Text(
                                  'Delete',
                                  style: TextStyle(color: Colors.red),
                                ),
                              ),
                            ],
                          );
                        },
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                      padding: const EdgeInsets.symmetric(vertical: 18),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(18),
                      ),
                    ),
                    child: const Icon(Icons.delete, color: AppColors.white),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  flex: 3,
                  child: CustomNextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => EditSpinInfoPage(transaction: transaction),
                        ),
                      );
                    },
                    text: 'Edit',
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}