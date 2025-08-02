import 'package:flutter/material.dart';
import 'package:toss_app/core/constants/app_colors.dart';
import 'package:toss_app/core/constants/app_text_styles.dart';

class CustomTextField extends StatelessWidget {
  final String hintText;
  final Icon? prefixIcon;
  final TextEditingController? controller;
  final TextInputType? keywordType;
 

 const CustomTextField({super.key, required this.hintText, this.prefixIcon, this.controller, this.keywordType});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 60,
      width: double.infinity,
      child: TextFormField(
        controller: controller,
        keyboardType: TextInputType.text,
        style: const TextStyle(color: AppColors.white, fontSize: 16), 
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle:  AppTextStyles.callout.copyWith(color: AppColors.gray2),
          filled: true,
          fillColor: AppColors.card, 
          contentPadding: const EdgeInsets.symmetric(vertical: 16.0, horizontal: 16.0),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(18.0),
            borderSide: BorderSide.none, 
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(18.0),
            borderSide: BorderSide.none, 
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(18.0),
            borderSide: BorderSide.none, 
          ),
      
          prefixIcon: prefixIcon ,

                 
        ),
      ),
    );
  }
}