import 'package:desa/features/fitness/controllers/fitness_controller.dart';
import 'package:desa/utils/components/headings/heading_subheading_widget.dart';
import 'package:desa/utils/components/text/app_text.dart';
import 'package:desa/utils/constants/app_colors.dart';
import 'package:desa/utils/constants/app_images.dart';
import 'package:desa/utils/constants/app_sizer.dart';
import 'package:desa/utils/constants/app_strings.dart';
import 'package:desa/utils/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

class FitnessCategoriesScreen extends StatelessWidget {
  const FitnessCategoriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    final controller = Get.put(FitnessController());
    controller.fetchCategories(context);
    controller.fetchCategory(context, "5");
    controller.fetchSession(context, "1");

    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 0,
        backgroundColor: AppColor.appBackgroundColor,
        surfaceTintColor: AppColor.appBackgroundColor,
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: AppSizer.horizontal15,
          vertical: AppSizer.vertical10,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: height * 0.02),
            const HeadingSubheadingWidget(
              heading: AppStrings.exericesMeditationHeading,
              subHeading: AppStrings.exericesMeditationSubHeading,
            ),
            SizedBox(height: height * 0.03),
            buildSections(
              context,
              AppStrings.fitzone,
              AppStrings.fitzoneHeading,
              AppImages.fitZone,
              () => context.push(AppRoutes.fitnessCategoryScreen),
            ),
            SizedBox(height: height * 0.02),
            buildSections(
              context,
              AppStrings.calmCorner,
              AppStrings.calmCornerHeading,
              AppImages.clamCorner,
              () => context.push(AppRoutes.fitnessCategoryScreen),
            )
          ],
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
