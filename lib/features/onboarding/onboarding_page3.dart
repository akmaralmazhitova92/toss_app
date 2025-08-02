import 'package:flutter/material.dart';
import 'package:toss_app/core/companents/custom_next_button.dart';
import 'package:toss_app/core/constants/app_text_styles.dart';
import 'package:toss_app/features/main/pages/main_page.dart';

class OnboardingPage3 extends StatelessWidget {
const OnboardingPage3({ super.key });

  @override
  Widget build(BuildContext context){
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.only(left: 18, right: 18, bottom: 20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Image.asset('assets/images/im3.png'),
            Text('See your spending and savings insights', style: AppTextStyles.title1Bold,
            textAlign: TextAlign.center,),
            CustomNextButton(onPressed: (){
              Navigator.push(context, MaterialPageRoute(builder: (context) => const MainPage()));
            }, text: 'Start',),
          ],
        ),
      ),
    );
  }
}