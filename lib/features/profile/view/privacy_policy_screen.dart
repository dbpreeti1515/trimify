import 'package:desa/utils/constants/app_sizer.dart';
import 'package:desa/utils/resuableScreenStructure/resuable_screen_structure.dart';
import 'package:flutter/material.dart';

class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

  Widget build(BuildContext context) {
    return ReusableScreenStructure(
      title: 'Privacy Policy',
      description:
      'Your privacy is important to us. This policy outlines how we collect, use, and protect your information.',
      bodyContent:Padding(


        padding:  EdgeInsets.symmetric(horizontal: AppSizer.horizontal20),
        child: Column()
      ),);
  }

}
