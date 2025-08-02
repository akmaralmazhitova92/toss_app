import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:toss_app/core/companents/custom_next_button.dart';
import 'package:toss_app/core/constants/app_colors.dart';
import 'package:toss_app/core/constants/app_text_styles.dart';
import 'package:toss_app/core/constants/toss_result.dart';
import 'package:toss_app/features/history/data/transaction_model.dart';
import 'package:toss_app/features/history/logic/transaction_provider.dart';
import 'package:toss_app/features/main/pages/main_page.dart';
import 'package:toss_app/features/toss/widgets/action_buttons.dart';
import 'package:toss_app/features/toss/widgets/info_card.dart';

class ResultPage extends StatefulWidget {
  final String purchaseDescription;
  final String price;
  final TossResult tossResult;

  const ResultPage({
    super.key,
    required this.purchaseDescription,
    required this.price,
    required this.tossResult,
  });

  @override
  State<ResultPage> createState() => _ResultPageState();
}

class _ResultPageState extends State<ResultPage> {
  TossResult? _selectedAction;
  late final Box _appBox;

  @override
  void initState() {
    super.initState();
    _appBox = Hive.box('appSettings');
    _loadConsecutiveCounts();
  }

  void _loadConsecutiveCounts() {
    _selectedAction = null;
  }

  Future<void> _saveConsecutiveCounts(TossResult userChoice) async {
    int buyCount = _appBox.get('buy_count', defaultValue: 0) as int;
    int dontBuyCount = _appBox.get('dont_buy_count', defaultValue: 0) as int;

    if (userChoice == TossResult.buy) {
      buyCount++;
      dontBuyCount = 0;
    } else {
      dontBuyCount++;
      buyCount = 0;
    }

    await _appBox.put('buy_count', buyCount);
    await _appBox.put('dont_buy_count', dontBuyCount);
  }

  @override
  Widget build(BuildContext context) {
    final bool isBuyResult = widget.tossResult == TossResult.buy;
    final String imagePath = isBuyResult
        ? 'assets/images/yes.png'
        : 'assets/images/delete.png';
    final String mainText = isBuyResult ? 'Buy!' : "Don't spend!";
    final Color mainTextColor = isBuyResult
        ? AppColors.white
        : AppColors.orange;

    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: _buildAppBar(),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 18.0),
        child: Column(
          children: [
            const SizedBox(height: 50),
            Image.asset(imagePath, height: 200, width: 200),
            const SizedBox(height: 30),
            Text(
              mainText,
              style: AppTextStyles.title1Bold.copyWith(color: mainTextColor),
            ),
            const SizedBox(height: 50),
            InfoCard(
              title: 'Purchase Description',
              value: widget.purchaseDescription,
            ),
            const SizedBox(height: 20),
            InfoCard(title: 'Price', value: '\$ ${widget.price}'),
            const SizedBox(height: 40),
            ActionButtons(
              selectedAction: _selectedAction,
              onActionSelected: (action) {
                setState(() {
                  _selectedAction = action;
                });
              },
            ),
            const SizedBox(height: 25),
            _buildSaveButton(context),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  AppBar _buildAppBar() {
    return AppBar(
      backgroundColor: AppColors.bg,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back_ios, color: AppColors.main),
        onPressed: () => Navigator.pop(context),
      ),
      title: const Text('Result', style: AppTextStyles.title3),
      centerTitle: true,
    );
  }

  Widget _buildSaveButton(BuildContext context) {
    return CustomNextButton(
      onPressed: _selectedAction != null
          ? () => _saveAndNavigate(context)
          : null,
      text: "Save",
      buttonColor: _selectedAction != null ? AppColors.main : AppColors.disMain,
      textColor: _selectedAction != null ? AppColors.white : AppColors.gray,
    );
  }

  void _saveAndNavigate(BuildContext context) async {
    final transactionProvider = Provider.of<TransactionProvider>(
      context,
      listen: false,
    );
    final userChoice = _selectedAction!;

    await _saveConsecutiveCounts(userChoice);

    final newTransaction = TransactionModel(
      description: widget.purchaseDescription,
      price: widget.price,
      tossResult: widget.tossResult,
      date: DateTime.now(),
      userChoice: userChoice,
    );

    transactionProvider.addTransaction(newTransaction);
    String message = _getSnackBarMessage(userChoice);
     Color snackBarColor;
  if (userChoice == TossResult.buy && _appBox.get('buy_count') as int >= 2) {
    snackBarColor = AppColors.orange;
  } else if (userChoice == TossResult.dontBuy && _appBox.get('dont_buy_count') as int >= 2) {
    snackBarColor = AppColors.gr; 
  } else {
    snackBarColor = AppColors.gr;
  }
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(
        builder: (context) => MainPage(snackBarMessage: message,
        snackBarColor: snackBarColor,),
      ),
      (route) => false,
    );
  }

  String _getSnackBarMessage(TossResult userChoice) {
    int buyCount = _appBox.get('buy_count', defaultValue: 0) as int;
    int dontBuyCount = _appBox.get('dont_buy_count', defaultValue: 0) as int;

    if (userChoice == TossResult.buy) {
      if (buyCount >= 2) {
        return 'You often agree to spend, should you reconsider your approach?';
      }
    } else {
      if (dontBuyCount >= 2) {
        return 'You’ve already saved money, great job!';
      }
    }
    return 'Saved in History.';
  }
}
