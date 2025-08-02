import 'package:flutter/material.dart';
import 'package:toss_app/features/onboarding/onboarding_page1.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({ super.key });

  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
    @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 2), (){
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const OnboardingPage1()),
      );
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(child: Image.asset('assets/images/question.png')),
    );
  }
}