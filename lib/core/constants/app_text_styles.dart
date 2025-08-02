import 'package:flutter/material.dart';
import 'package:toss_app/core/constants/app_colors.dart';

class AppTextStyles {
 
  static const title1Bold = TextStyle(
    fontSize: 28,
    height: 34 / 28,
    fontWeight: FontWeight.w700,
    color: AppColors.white,
    fontFamily:  'SF Pro',
  );
   static const title2 = TextStyle(
    fontSize: 22,
    fontWeight: FontWeight.w700,
    color: AppColors.white,
    fontFamily:  'SF Pro',
  );
  static const title3 = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w600,
    color: AppColors.white,
    fontFamily:  'SF Pro',
  );
    static const headlineRegular = TextStyle(
    fontSize: 17,
    fontWeight: FontWeight.w600,
    color: AppColors.white,
    fontFamily:  'SF Pro',
    
  );
  static const subHeadline = TextStyle(
    fontSize: 15,
    fontWeight: FontWeight.w600,
    color: AppColors.white,
    fontFamily:  'SF Pro',
    
  );
  static const callout = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w400,
    color: AppColors.white,
    fontFamily:  'SF Pro',
    
  );
   static const footNote = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w600,
    color: AppColors.gray,
    fontFamily:  'SF Pro',
    
  );
}