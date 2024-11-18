import 'package:desa/utils/components/text/app_text.dart';
import 'package:desa/utils/constants/app_colors.dart';
import 'package:desa/utils/constants/app_images.dart';
import 'package:desa/utils/constants/app_sizer.dart';
import 'package:desa/utils/constants/app_strings.dart';
import 'package:desa/utils/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ProgressCategoriesScreen extends StatelessWidget {
  const ProgressCategoriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: AppSizer.horizontal15,
            vertical: AppSizer.vertical10,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: height * 0.02),
              MySofiaSansText(
                text: AppStrings.progressHeading,
                fontSize: AppSizer.fontSize30,
                fontWeight: FontWeight.w800,
              ),
              SizedBox(height: height * 0.01),
              MyManropeText(
                text: AppStrings.progressSubheading,
                color: AppColor.bodyTextColor,
                height: width * 0.004,
                fontWeight: FontWeight.w700,
                fontSize: AppSizer.fontSize12,
              ),
              SizedBox(height: height * 0.03),
              buildSections(
                context,
                AppStrings.myNutritionDiaryHeading,
                AppStrings.myNutritionDiarySubheading,
                AppImages.nutritionBanner,
                () => context.push(AppRoutes.myNutritionDiaryScreen),
              ),
              SizedBox(height: height * 0.02),
              buildSections(
                context,
                AppStrings.waterMoniter,
                AppStrings.waterMoniterSubHeading,
                AppImages.waterBanner,
                () => context.push(AppRoutes.waterMonitorScreen),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget buildSections(
    BuildContext context,
    String heading,
    String subHeading,
    String image,
    VoidCallback onTap,
  ) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return InkWell(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        height: height * 0.21,
        padding: EdgeInsets.all(AppSizer.horizontal15),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          image: DecorationImage(
            image: AssetImage(image),
            fit: BoxFit.cover,
            filterQuality: FilterQuality.high,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            MySofiaSansText(
              text: heading,
              fontSize: AppSizer.fontSize14,
              height: width * 0.0027,
              fontWeight: FontWeight.bold,
              color: AppColor.white,
            ),
            SizedBox(height: height * 0.005),
            MyManropeText(
              text: subHeading,
              height: width * 0.0036,
              fontWeight: FontWeight.w500,
              fontSize: AppSizer.fontSize11,
              color: AppColor.white.withOpacity(0.8),
            ),
          ],
        ),
      ),
    );
  }
}
