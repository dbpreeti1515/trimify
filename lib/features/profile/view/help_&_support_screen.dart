import 'package:desa/utils/cards/image_title_card.dart';
import 'package:desa/utils/components/text/app_text.dart';
import 'package:desa/utils/constants/app_colors.dart';
import 'package:desa/utils/constants/app_sizer.dart';
import 'package:desa/utils/resuableScreenStructure/resuable_screen_structure.dart';
import 'package:desa/utils/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class HelpAndSupportScreen extends StatelessWidget {
  const HelpAndSupportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ReusableScreenStructure(
        title: 'Help & Support',
        description:
            'Find answers, get support, and learn how to make the most of the app.',
        bodyContent: Column(
          children: [
            ImageTitleCard(
                svg: "assets/profileIcons/mail-line.svg",
                heading: "Send us an E-Mail",
                onTap: () {}),
            ImageTitleCard(
                svg: "assets/profileIcons/question-line.svg",
                heading: "FAQ",
                onTap: () {
                  context.push(AppRoutes.FAQ_SCREEN);
                }),
            ImageTitleCard(
                svg: "assets/profileIcons/file-lock-line.svg",
                heading: "Privacy Policy",
                onTap: () {
                  context.push(AppRoutes.PRIVACY_POLICY_SCREEN);
                }),
            ImageTitleCard(
                svg: "assets/profileIcons/file-text-line.svg",
                heading: "Terms & Conditions",
                onTap: () {
                  context.push(AppRoutes.TERMS_AND_CONDITION_SCREEN);
                }),
            ImageTitleCard(
                svg: "assets/profileIcons/star-half-line.svg",
                heading: "Rate Us",
                onTap: () {}),
          ],
        ));
  }
}
