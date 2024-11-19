import 'package:desa/utils/constants/app_sizer.dart';
import 'package:desa/utils/resuableScreenStructure/resuable_screen_structure.dart';
import 'package:flutter/material.dart';

class TermsAndConditionScreen extends StatelessWidget {
  const TermsAndConditionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ReusableScreenStructure(
      title: 'Terms and Conditions',
      description:
      'These terms govern your use of our app. Please read them carefully.',
      bodyContent:Padding(

          padding:  EdgeInsets.symmetric(horizontal: AppSizer.horizontal20),
          child: Column()
      ),);
  }
}
