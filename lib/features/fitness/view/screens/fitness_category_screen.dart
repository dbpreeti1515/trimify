import 'package:desa/features/fitness/controllers/fitness_controller.dart';
import 'package:desa/utils/components/background/custom_background_widget.dart';
import 'package:desa/utils/components/text/app_text.dart';
import 'package:desa/utils/constants/app_colors.dart';
import 'package:desa/utils/constants/app_sizer.dart';
import 'package:desa/utils/constants/app_strings.dart';
import 'package:desa/utils/constants/app_svg.dart';
import 'package:desa/utils/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

class FitnessCategoryScreen extends StatelessWidget {
  const FitnessCategoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    final controller = FitnessController.instance;
    return CustomWidgetFromBackGround(
        backgroundImage: "assets/fitness/Exerise.svg",
        child: Obx(() {
          // If loading
          if (controller.isCategoriesLoading) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }
          // If error
          // if (!controller.isCategoriesLoading &&
          //     controller.categories.isEmpty) {}
          else {
            // If Data
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: height * 0.18),
                MySofiaSansText(
                  text: controller.category.categoryHeading ?? "",
                  // text: AppStrings.fitzone,
                  fontSize: AppSizer.fontSize30,
                  height: width * 0.0027,
                  fontWeight: FontWeight.w800,
                ),
                SizedBox(height: height * 0.01),
                MyManropeText(
                  text: controller.category.categorySubHeading ?? "",
                  //    text: AppStrings.fitzoneTitle,
                  color: AppColor.bodyTextColor,
                  height: width * 0.004,
                  fontWeight: FontWeight.w700,
                  fontSize: AppSizer.fontSize12,
                ),
                SizedBox(height: height * 0.05),
                buildSections(
                  context: context,
                  svg: AppSvg.book,
                  heading: "Introduction",
                  subHeading:
                      "Ignite your fitness journey with dynamic workouts and training tips.",
                  onTap: () => context.push(AppRoutes.fitnessIntroScreen),
                ),
                SizedBox(height: height * 0.022),
                buildSections(
                  context: context,
                  svg: AppSvg.play,
                  heading: "Workout Sessions",
                  subHeading:
                      "Explore targeted exercises for every fitness level.",
                  onTap: () => context.push(AppRoutes.fitnessSessionsScreen),
                ),
              ],
            );
          }
        }));
  }

  Widget buildSections({
    required BuildContext context,
    required String svg,
    required String heading,
    required String subHeading,
    required VoidCallback onTap,
  }) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: AppSizer.horizontal15,
          vertical: AppSizer.vertical8,
        ),
        decoration: BoxDecoration(
          color: AppColor.white,
          borderRadius: BorderRadius.circular(8),
          boxShadow: [
            BoxShadow(
              color: AppColor.black.withOpacity(0.1),
              offset: Offset.zero,
              blurRadius: 3.0,
              spreadRadius: 0.0,
            ),
          ],
        ),
        child: Row(
          children: [
            SvgPicture.asset(svg),
            SizedBox(width: width * 0.04),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                MySofiaSansText(
                  text: heading,
                  fontSize: AppSizer.fontSize15,
                  fontWeight: FontWeight.w900,
                ),
                SizedBox(height: height * 0.004),
                SizedBox(
                  width: width * 0.6,
                  child: MyManropeText(
                    text: subHeading,
                    color: AppColor.bodyTextColor,
                    height: width * 0.004,
                    fontWeight: FontWeight.w700,
                    fontSize: AppSizer.fontSize10,
                  ),
                ),
              ],
            ),
            const Spacer(),
            SvgPicture.asset(AppSvg.arrow),
          ],
        ),
      ),
    );
  }
}
