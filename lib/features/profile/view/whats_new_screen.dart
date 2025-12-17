import 'package:desa/features/authentication/controllers/auth_controller.dart';
import 'package:desa/utils/components/buttons/customeElevatedButton.dart';
import 'package:desa/utils/constants/app_colors.dart';
import 'package:desa/utils/constants/app_sizer.dart';
import 'package:desa/utils/resuableScreenStructure/resuable_screen_structure.dart';
import 'package:desa/utils/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

class WhatsNewScreen extends StatelessWidget {
  WhatsNewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final authController = Get.put(AuthController(context));

    return ReusableScreenStructure(
      isBackButton: false,
      title: "What's New",
      description: "Version: ${authController.currentAppVersion}", // "Version: 1.0.7",
      bodyContent: Column(
        children: [
          // _buildFeatureItem(
          //   icon: Icons.calendar_view_month,
          //   title: "Yearly Overview Calendar",
          //   description:
          //       "You can now visualize your streaks and see the days you reset the counter in a new, compact yearly calendar!",
          //   iconColor: buttonColor,
          //   textColor: primaryTextColor,
          //   descriptionColor: secondaryTextColor,
          // ),
          // SizedBox(height: AppSizer.height * 0.03),
          // _buildFeatureItem(
          //   icon: Icons.bolt,
          //   title: "Performance Boost",
          //   description:
          //       "Enjoy a faster, smoother, and more responsive experience throughout the app.",
          //   iconColor: AppColor.primaryColor5,
          //   textColor: AppColor.darkGreyColor,
          //   descriptionColor: AppColor.greyTextColor,
          // ),
          // SizedBox(height: AppSizer.height * 0.03),
          _buildFeatureItem(
            icon: Icons.auto_awesome,
            title: "AI Meal Scan",
            description:
                "Instantly log your food by snapping a photo. Our new AI will identify your meal and add it directly to your daily consumed list!",
            iconColor: AppColor.primaryColor5,
            textColor: AppColor.darkGreyColor,
            descriptionColor: AppColor.greyTextColor,
          ),

          SizedBox(height: AppSizer.height * 0.03),

          _buildFeatureItem(
            icon: Icons.run_circle_outlined,
            title: "Daily Step Tracking",
            description:
            "Stay active and monitor your progress with our new, integrated daily step counter.",
            iconColor: AppColor.primaryColor5,
            textColor: AppColor.darkGreyColor,
            descriptionColor: AppColor.greyTextColor,
          ),
          SizedBox(height: AppSizer.height * 0.03),

          // --- Feature 3: Smarter Food Search ---
          _buildFeatureItem(
            icon: Icons.manage_search,
            title: "Smarter Food Search",
            description:
            "Finding the right food is now easier. Search results are neatly organized into 'Recipes' and 'Ingredients' for quicker logging.",
            iconColor: AppColor.primaryColor5,
            textColor: AppColor.darkGreyColor,
            descriptionColor: AppColor.greyTextColor,
          ),

          SizedBox(
            height: AppSizer.height * 0.05,
          ),
          CustomeButton(
            text: 'Continue',
            onPressed: () => context.pushReplacement(AppRoutes.HOME),
            horizontalPadding: AppSizer.width * 0.08,
          )
        ],
      ),
    );
  }

  Widget _buildFeatureItem({
    required IconData icon,
    required String title,
    required String description,
    required Color iconColor,
    required Color textColor,
    required Color descriptionColor,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 32, color: iconColor),
        const SizedBox(width: 20),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: textColor,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                description,
                style: TextStyle(
                  fontSize: 15,
                  color: descriptionColor,
                  height: 1.4,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

// SafeArea(
// child: Padding(
// padding: const EdgeInsets.symmetric(horizontal: 24.0),
// child: Column(
// crossAxisAlignment: CrossAxisAlignment.stretch,
// children: [
// const SizedBox(height: 60),
// const Text(
// "What's New",
// textAlign: TextAlign.center,
// style: TextStyle(
// fontSize: 28,
// fontWeight: FontWeight.bold,
// color: primaryTextColor,
// ),
// ),
// const SizedBox(height: 8),
// const Text(
// "Version: 1.1.2",
// textAlign: TextAlign.center,
// style: TextStyle(
// fontSize: 16,
// color: secondaryTextColor,
// ),
// ),
// const SizedBox(height: 50),
// _buildFeatureItem(
// icon: Icons.calendar_view_month,
// title: "Yearly Overview Calendar",
// description:
// "You can now visualize your streaks and see the days you reset the counter in a new, compact yearly calendar!",
// iconColor: buttonColor,
// textColor: primaryTextColor,
// descriptionColor: secondaryTextColor,
// ),
// const SizedBox(height: 30),
// _buildFeatureItem(
// icon: Icons.settings_suggest,
// title: "Optimized for iOS 18",
// description:
// "The app is now fully optimized for iOS 18 and its latest features.",
// iconColor: buttonColor,
// textColor: primaryTextColor,
// descriptionColor: secondaryTextColor,
// ),
// const SizedBox(height: 30),
// _buildFeatureItem(
// icon: Icons.auto_awesome,
// title: "Polished UI",
// description:
// "Enjoy a more refined and polished user interface for an even smoother and more enjoyable experience.",
// iconColor: buttonColor,
// textColor: primaryTextColor,
// descriptionColor: secondaryTextColor,
// ),
// const Spacer(),
// ElevatedButton(
// onPressed: () {
// Navigator.of(context).pop();
// },
// style: ElevatedButton.styleFrom(
// backgroundColor: buttonColor,
// foregroundColor: Colors.white,
// padding: const EdgeInsets.symmetric(vertical: 18),
// shape: RoundedRectangleBorder(
// borderRadius: BorderRadius.circular(16),
// ),
// ),
// child: const Row(
// mainAxisAlignment: MainAxisAlignment.center,
// children: [
// Icon(Icons.check_circle_outline, size: 20),
// SizedBox(width: 10),
// Text(
// "Continue",
// style: TextStyle(
// fontSize: 18,
// fontWeight: FontWeight.bold,
// ),
// ),
// ],
// ),
// ),
// const SizedBox(height: 40),
// ],
// ),
// ),
// )
