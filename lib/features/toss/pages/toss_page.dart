import 'dart:math';

import 'package:flutter/material.dart';
import 'package:toss_app/core/companents/custom_app_bar.dart';
import 'package:toss_app/core/companents/custom_next_button.dart';
import 'package:toss_app/core/companents/custom_text_field.dart';
import 'package:toss_app/core/constants/app_colors.dart';
import 'package:toss_app/core/constants/app_text_styles.dart';
import 'package:toss_app/core/constants/toss_result.dart';
import 'package:toss_app/features/toss/pages/result_page.dart';

class TossPage extends StatefulWidget {
  const TossPage({super.key});

  @override
  _TossPageState createState() => _TossPageState();
}

class _TossPageState extends State<TossPage> with SingleTickerProviderStateMixin {
  final TextEditingController _purchaseDescriptionController = TextEditingController();
  final TextEditingController _priceController = TextEditingController();
  bool _isButtonActive = false;
  bool _isLoading = false;
  late AnimationController _animationController;
  late Animation<double> _animation; 
  TossResult? _tossResult; 
 
  @override
  void initState() {
    super.initState();
    _purchaseDescriptionController.addListener(_updateButtonState);
    _priceController.addListener(_updateButtonState);
    _updateButtonState();

    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    );

    _animation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: Curves.easeInOut,
      ),
    );

    _animationController.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        setState(() {
          _isLoading = false;
          final random = Random();
          _tossResult = random.nextBool() ? TossResult.buy : TossResult.dontBuy;
        });
          Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ResultPage(
              purchaseDescription: _purchaseDescriptionController.text,
              price: _priceController.text, tossResult: _tossResult!,
            ),
          ),
        );
        
      }
    });
  }

  @override
  void dispose() {
    _purchaseDescriptionController.removeListener(_updateButtonState);
    _priceController.removeListener(_updateButtonState);
    _purchaseDescriptionController.dispose();
    _priceController.dispose();
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: 'Toss'),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.only(left: 18, right: 18),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _isLoading
                  ? FadeTransition(
                      opacity: _animation,
                      child: Center(
                        child: SizedBox(
                          height: 300,
                          width: 300,
                          child: Image.asset(
                            'assets/images/coin_animation.gif',
                            fit: BoxFit.contain,
                          ),
                        ),
                      ),
                    )
                  : Image.asset('assets/images/question.png'),

              Text(
                'Purchase Description',
                style: AppTextStyles.callout.copyWith(color: AppColors.gray2),
              ),
              const SizedBox(height: 8),
              AbsorbPointer(
                absorbing: _isLoading,
                child: CustomTextField(
                  hintText: 'Buy a book',
                  controller: _purchaseDescriptionController,
                ),
              ),
              const SizedBox(height: 15),
              Text(
                'Price',
                style: AppTextStyles.callout.copyWith(color: AppColors.gray2),
              ),
              const SizedBox(height: 8),
              AbsorbPointer(
                absorbing: _isLoading,
                child: CustomTextField(
                  hintText: '20',
                  prefixIcon: Icon(Icons.attach_money, color: AppColors.gray2),
                  keywordType: TextInputType.number,
                  controller: _priceController,
                ),
              ),
              const SizedBox(height: 40),
              CustomNextButton(
                onPressed: _isButtonActive && !_isLoading
                    ? _onSpinButtonPressed
                    : null,
                text: 'Spin',
                              
              ),
            ],
          ),
        ),
      ),
    );
  }
  void _updateButtonState() {
    setState(() {
      _isButtonActive = _purchaseDescriptionController.text.isNotEmpty &&
          _priceController.text.isNotEmpty;
    });
  }

  void _onSpinButtonPressed() {
    if (_isButtonActive && !_isLoading) {
      setState(() {
        _isLoading = true;
        final random = Random();
        _tossResult = random.nextBool() ? TossResult.buy : TossResult.dontBuy;
      
      });
      _animationController.reset();
      _animationController.forward();

      String description = _purchaseDescriptionController.text;
      String price = _priceController.text;
      debugPrint('Description: $description, Price: $price');
    }
  }

}