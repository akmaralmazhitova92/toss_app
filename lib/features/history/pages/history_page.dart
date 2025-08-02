import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:toss_app/core/companents/custom_app_bar.dart';
import 'package:toss_app/core/companents/custom_next_button.dart';
import 'package:toss_app/core/constants/app_colors.dart';
import 'package:toss_app/core/constants/app_text_styles.dart';
import 'package:toss_app/features/history/logic/transaction_provider.dart';
import 'package:toss_app/features/history/widgets/history_list.dart';
import 'package:toss_app/features/main/pages/main_page.dart';

class HistoryPage extends StatelessWidget {
  const HistoryPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final transactionProvider = Provider.of<TransactionProvider>(context);
    final transactions = transactionProvider.transactions;
    return Scaffold(
      appBar: CustomAppBar(title: 'History'),
      body: transactions.isEmpty?
       Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0), 
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center, 
            children: <Widget>[
              Image.asset(
                'assets/images/question.png',
                height: 200, 
              ),
              const SizedBox(height: 30), 
              const Text(
                'Empty here', 
                style: AppTextStyles.title1Bold,
              ),
              const SizedBox(height: 10), 
               Text(
                'Tap to spin and make a decision!',
                textAlign: TextAlign.center,
                style: AppTextStyles.subHeadline.copyWith(color: AppColors.gray),
              ),
              const SizedBox(height: 40),
              CustomNextButton(onPressed: (){
                Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const MainPage()));
              }, text: 'Toss a Coin!')
            ],
          ),
        ),
      )
      : ListView.builder(
    padding: const EdgeInsets.all(16.0),
              itemCount: transactions.length,
              itemBuilder: (context, index) {
                final transaction = transactions[index];
                return HistoryList(
                  userChoice: transaction.userChoice,
                  description: transaction.description,
                  price: transaction.price,
                  result: transaction.tossResult,
                  date: transaction.date,
                  transaction: transaction,

                  
                );
              },
                )
    );
  }
}