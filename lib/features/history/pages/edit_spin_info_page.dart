import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:toss_app/core/companents/custom_next_button.dart';
import 'package:toss_app/core/companents/custom_text_field.dart';
import 'package:toss_app/core/constants/app_colors.dart';
import 'package:toss_app/core/constants/app_text_styles.dart';
import 'package:toss_app/core/constants/toss_result.dart';
import 'package:toss_app/features/history/data/transaction_model.dart';
import 'package:toss_app/features/history/logic/transaction_provider.dart';

class EditSpinInfoPage extends StatefulWidget {
  final TransactionModel transaction;

  const EditSpinInfoPage({super.key, required this.transaction});

  @override
  _EditSpinInfoPageState createState() => _EditSpinInfoPageState();
}

class _EditSpinInfoPageState extends State<EditSpinInfoPage> {
  late TossResult _currentUserChoice;
  late TextEditingController _descriptionController;
  late TextEditingController _priceController;
  late bool _isEdited;

  @override
  void initState() {
    super.initState();
    _currentUserChoice = widget.transaction.userChoice;
    _descriptionController = TextEditingController(
      text: widget.transaction.description,
    );
    _priceController = TextEditingController(text: widget.transaction.price);
    _isEdited = false;
    _descriptionController.addListener(_checkIfEdited);
    _priceController.addListener(_checkIfEdited);
  }

  @override
  void dispose() {
    _descriptionController.removeListener(_checkIfEdited);
    _descriptionController.dispose();
    _priceController.removeListener(_checkIfEdited);
    _priceController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    String resultImagePath;
    if (widget.transaction.tossResult == TossResult.buy) {
      resultImagePath = 'assets/images/yes.png';
    } else {
      resultImagePath = 'assets/images/delete.png';
    }

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.bg,
        title: Text('Edit Spin Info', style: AppTextStyles.title3),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: AppColors.main),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        actions: [
          if (_isEdited)
            TextButton(
              onPressed: _onSave,
              child: Text(
                'Save',
                style: AppTextStyles.headlineRegular.copyWith(
                  color: AppColors.main,
                ),
              ),
            ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Image.asset(resultImagePath, height: 220, width: 220),
            const SizedBox(height: 20),
            Text(
              widget.transaction.userChoice == TossResult.buy
                  ? 'Buy!'
                  : "Don't Buy!",
              style: AppTextStyles.title1Bold.copyWith(
                color: widget.transaction.userChoice == TossResult.buy
                    ? AppColors.white
                    : AppColors.orange,
              ),
            ),
            const SizedBox(height: 40),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Purchase Description',
                  style: AppTextStyles.subHeadline.copyWith(
                    color: AppColors.gray,
                  ),
                ),

                const SizedBox(height: 10),
                CustomTextField(
                  hintText: widget.transaction.description,
                  controller: _descriptionController,
                ),
                const SizedBox(height: 20),
                Text(
                  'Price',
                  style: AppTextStyles.subHeadline.copyWith(
                    color: AppColors.gray,
                  ),
                ),
                const SizedBox(height: 10),
                CustomTextField(
                  hintText: widget.transaction.price,
                  controller: _priceController,
                ),
              ],
            ),

            const SizedBox(height: 40),

            Row(
              children: [
                Expanded(
                  child: CustomNextButton(
                    onPressed: () {
                      setState(() {
                        _currentUserChoice = TossResult.dontBuy;
                      });
                      _checkIfEdited();
                    },
                    text: 'don \'t buy',
                    buttonColor: _currentUserChoice == TossResult.dontBuy
                        ? AppColors.main
                        : AppColors.disMain,

                    textColor: _currentUserChoice == TossResult.dontBuy
                        ? AppColors.white
                        : AppColors.main,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: CustomNextButton(
                    onPressed: () {
                      setState(() {
                        _currentUserChoice = TossResult.buy;
                      });
                      _checkIfEdited();
                    },
                    text: 'Buy',
                    buttonColor: _currentUserChoice == TossResult.buy
                        ? AppColors.main
                        : AppColors.disMain,

                    textColor: _currentUserChoice == TossResult.buy
                        ? AppColors.white
                        : AppColors.main,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _checkIfEdited() {
    final bool hasDecisionChanged =
        _currentUserChoice != widget.transaction.userChoice;
    final bool hasDescriptionChanged =
        _descriptionController.text != widget.transaction.description;
    final bool hasPriceChanged =
        _priceController.text != widget.transaction.price;
    setState(() {
      _isEdited =
          hasDecisionChanged || hasDescriptionChanged || hasPriceChanged;
    });
  }

  void _onSave() {
    final transactionProvider = Provider.of<TransactionProvider>(
      context,
      listen: false,
    );
    final newTransaction = TransactionModel(
      description: _descriptionController.text,
      price: _priceController.text,
      tossResult: widget.transaction.tossResult,
      date: widget.transaction.date,
      userChoice: _currentUserChoice,
    );
    transactionProvider.updateTransaction(widget.transaction, newTransaction);
    Navigator.pop(context);
  }
}
