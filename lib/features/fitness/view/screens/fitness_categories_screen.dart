import 'package:desa/features/fitness/controllers/fitness_controller.dart';
import 'package:desa/features/fitness/controllers/introduction_controller.dart';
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
import 'package:shimmer/shimmer.dart';

class FitnessCategoriesScreen extends StatelessWidget {
  const FitnessCategoriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    final controller = Get.put(FitnessController());
    controller.fetchCategories(context);
   controller.fetchCategory(context, "5");
    //intro.fetchIntroduction(context, "5");

    //controller.fetchSessions(context, "5");
    // controller.fetchSession(context, "1");

    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 0,
        backgroundColor: AppColor.appBackgroundColor,
        surfaceTintColor: AppColor.appBackgroundColor,
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: AppSizer.horizontal15,
              vertical: AppSizer.vertical10,
            ),
            child: Obx(
              () => Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: height * 0.02),
                  const HeadingSubheadingWidget(
                    heading: AppStrings.exericesMeditationHeading,
                    subHeading: AppStrings.exericesMeditationSubHeading,
                  ),
                  SizedBox(height: height * 0.03),
                  // If loading
                  if (controller.isCategoriesLoading) ...[
                    ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: 4,
                      itemBuilder: (context, index) {
                        return FitnessCategoriesShimmerCard();
                      },
                    ),
                  ],
                  // If error
                  if (!controller.isCategoriesLoading &&
                      controller.categories.isEmpty)
                    ...[],
                  // If Data
                  ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: controller.categories.length,
                    itemBuilder: (context, index) {
                      final category = controller.categories[index];
                      return buildSections(
                          context,
                          // AppStrings.fitzone,
                          category.heading ?? "",
                          category.subHeading ?? "",
                          // category.image ?? "",
                          AppImages.fitZone, () {
                        context.push(AppRoutes.fitnessCategoryScreen);
                        controller.fetchCategory(
                          context,
                          category.id.toString(),
                        );
                      }
                          // () => context.push(AppRoutes.fitnessCategoryScreen),
                          );
                    },
                  ),
                  // buildSections(
                  //   context,
                  //   AppStrings.fitzone,
                  //   AppStrings.fitzoneHeading,
                  //   AppImages.fitZone,
                  //   () => context.push(AppRoutes.fitnessCategoryScreen),
                  // ),
                  // SizedBox(height: height * 0.02),
                  // buildSections(
                  //   context,
                  //   AppStrings.calmCorner,
                  //   AppStrings.calmCornerHeading,
                  //   AppImages.clamCorner,
                  //   () => context.push(AppRoutes.fitnessCategoryScreen),
                  // )
                ],
              ),
            )),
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
        height: height * 0.25,
        padding: EdgeInsets.all(AppSizer.horizontal15),
        margin: EdgeInsets.only(bottom: height * 0.02),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: Colors.grey.withOpacity(0.8),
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

class FitnessCategoriesShimmerCard extends StatelessWidget {
  const FitnessCategoriesShimmerCard({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return Shimmer.fromColors(
      baseColor: Colors.grey.shade300,
      highlightColor: Colors.grey.shade100,
      child: Container(
        width: double.infinity,
        height: height * 0.25,
        padding: EdgeInsets.all(15.0),
        margin: EdgeInsets.only(bottom: height * 0.02),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: Colors.grey.withOpacity(0.8),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Container(
              width: width * 0.6, // Adjust shimmer text width
              height: height * 0.02, // Adjust shimmer text height
              color: Colors.white,
            ),
            SizedBox(height: height * 0.005),
            Container(
              width: width * 0.4, // Adjust shimmer text width
              height: height * 0.015, // Adjust shimmer text height
              color: Colors.white.withOpacity(0.8),
            ),
          ],
        ),
      ),
    );
  }
}
