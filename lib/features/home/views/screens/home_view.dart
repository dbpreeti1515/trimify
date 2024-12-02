import 'package:desa/features/home/controllers/home_controller.dart';
import 'package:desa/features/home/views/widgets/Info_card.dart';
import 'package:desa/features/home/views/widgets/custome_listTile.dart';
import 'package:desa/features/home/views/widgets/dietSummeryList.dart';
import 'package:desa/features/home/views/widgets/home_appbar.dart';
import 'package:desa/features/home/views/widgets/home_quotes_section.dart';
import 'package:desa/features/home/views/widgets/home_water_section.dart';
import 'package:desa/utils/components/buttons/customeElevatedButton.dart';
import 'package:desa/utils/components/container/customeContiner.dart';
import 'package:desa/utils/components/text/app_text.dart';
import 'package:desa/utils/constants/app_colors.dart';
import 'package:desa/utils/constants/app_sizer.dart';
import 'package:desa/utils/constants/app_strings.dart';
import 'package:desa/utils/constants/app_svg.dart';
import 'package:desa/utils/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(HomeController());
    final size = MediaQuery.of(context).size;
    final height = size.height;
    final width = size.width;
    final spacer = SizedBox(height: height * 0.03);

    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(AppSizer.appBarHeight),
        child: const HomeAppBar(),
      ),
      body: ListView(
        padding: EdgeInsets.symmetric(
          vertical: height * 0.02,
          horizontal: AppSizer.horizontal15,
        ),
        physics: const BouncingScrollPhysics(),
        children: [
          const HomeQuotesSection(),
          // _buildMotivationCard(width, height),
          spacer,
          _buildDietSummaryCard(width, height, context),
          spacer,
          const HomeWaterSection(),
          // _buildWaterMonitorCard(width, height, context),
          spacer,
          _buildExerciseRoutineCard(width, height),
          spacer,
          _buildCalmCornerCard(width, height, context),
          spacer,
          _buildDiscoverMoreCard(width, height),
          spacer,
        ],
      ),
    );
  }

  Widget _buildDietSummaryCard(
      double width, double height, BuildContext context) {
    return CustomContainer(
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: width * 0.04,
          vertical: height * 0.02,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSectionHeader(
              AppStrings.dietSummaryTitle,
              AppStrings.viewReport,
              width,
              () {
                context.push(AppRoutes.myNutritionDiaryScreen);
              },
            ),
            SizedBox(height: height * 0.007),
            MyManropeText(
              text: AppStrings.dietSummarySubtitle,
              color: AppColor.greyTextColor,
              fontSize: AppSizer.fontSize13,
            ),
            SizedBox(height: height * 0.03),
            DietSummaryList(),
          ],
        ),
      ),
    );
  }

  Widget _buildExerciseRoutineCard(double width, double height) {
    final controller = HomeController.instance;
    return CustomContainer(
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: width * 0.04,
          vertical: height * 0.02,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            MyManropeText(
              text: AppStrings.exerciseRoutineTitle,
              fontWeight: FontWeight.w800,
              fontSize: AppSizer.fontSize18,
            ),
            SizedBox(height: height * 0.007),
            MyManropeText(
              text: AppStrings.exerciseRoutineSubtitle,
              color: AppColor.greyTextColor,
              fontSize: AppSizer.fontSize13,
            ),
            SizedBox(height: height * 0.02),
            Obx(() {
              final workoutSessions = controller.workoutSessions;
              final isExpanded = controller.isExpanded.value;
              final remainingItemCount = workoutSessions.length - 4;

              // Determine the item count based on expanded/collapsed state
              int calculateItemCount() {
                return isExpanded
                    ? workoutSessions.length + 1
                    : (workoutSessions.length > 4 ? 5 : workoutSessions.length);
              }

              bool shouldShowViewMoreButton(int index) =>
                  !isExpanded && index == 4 && workoutSessions.length > 4;

              bool shouldShowShowLessButton(int index) =>
                  isExpanded && index == workoutSessions.length;

              return ListView.builder(
                physics: const NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                itemCount: calculateItemCount(),
                padding: EdgeInsets.zero,
                itemBuilder: (context, index) {
                  // Display the "View More" button
                  if (shouldShowViewMoreButton(index)) {
                    return ActionListTile(
                      title: '+ $remainingItemCount More Activities',
                      onTap: () => controller.isExpanded.value = true,
                      iconSize: width * 0.035,
                    );
                  }
                  // Display the "Show Less" button
                  if (shouldShowShowLessButton(index)) {
                    return ActionListTile(
                      title: 'Show less',
                      onTap: () => controller.isExpanded.value = false,
                      iconSize: width * 0.035,
                    );
                  }

                  // Display the workout session item
                  final session = workoutSessions[index];
                  return Column(
                    children: [
                      CustomListTile(
                        iconPath: session.iconPath,
                        title: session.title,
                        subtitle: '${session.time} • ${session.kcal}',
                        onTap: () {
                          context.push(AppRoutes.fitnessSessionScreen);
                          // Define action on tap
                        },
                      ),
                      Divider()
                    ],
                  );
                },
              );
            }),
          ],
        ),
      ),
    );
  }

  Widget _buildCalmCornerCard(
      double width, double height, BuildContext context) {
    return Center(
      child: CustomContainer(
        color: AppColor.cardBackGroundBlueColor,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _buildCalmCornerDetails(width, height, context),
            Image.asset(
              AppSvg.homeBanner2,
              width: width * 0.48,
              // height: height * 0.185,
              fit: BoxFit.cover,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDiscoverMoreCard(double width, double height) {
    return CustomContainer(
      child: Padding(
        padding: EdgeInsets.symmetric(
            horizontal: width * 0.04, vertical: height * 0.02),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            MyManropeText(
              text: AppStrings.discoverMoreTitle,
              fontWeight: FontWeight.w800,
              fontSize: AppSizer.fontSize18,
            ),
            SizedBox(height: height * 0.005),
            MyManropeText(
              text: AppStrings.discoverMoreSubtitle,
              color: AppColor.greyTextColor,
              fontSize: AppSizer.fontSize13,
            ),
            SizedBox(height: height * 0.03),
            _buildGridInfoCards(width, height),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(
      String title, String actionText, double width, VoidCallback ontap) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        MyManropeText(
          text: title,
          fontWeight: FontWeight.w800,
          fontSize: AppSizer.fontSize18,
          height: 0,
        ),
        InkWell(
          onTap: ontap,
          child: Padding(
            padding: const EdgeInsets.all(4),
            child: MyManropeText(
              text: actionText,
              fontWeight: FontWeight.w800,
              fontSize: AppSizer.fontSize11,
              color: AppColor.primaryColor2,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildGridInfoCards(double width, double height) {
    final controller = HomeController.instance;
    return GridView.builder(
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      padding: EdgeInsets.all(width * 0.02),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: width * 0.045,
        mainAxisSpacing: height * 0.02,
        childAspectRatio: width / (height * 0.445),
      ),
      itemCount: 4,
      itemBuilder: (context, index) {
        final cardData = controller.infoCardData[index];
        return InkWell(
          onTap: () {
            context.push(AppRoutes.DISCOVER_MORE_SCREEN);
          },
          child: InfoCard(
            iconPath: cardData['iconPath']!,
            title: cardData['title']!,
            description: cardData['description']!,
          ),
        );
      },
    );
  }

  Widget _buildCalmCornerDetails(
      double width, double height, BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: width * 0.045,
        vertical: height * 0.015,
      ),
      child: SizedBox(
        width: width * 0.35,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            MyManropeText(
              text: AppStrings.calmCornerTitle,
              fontWeight: FontWeight.w900,
              fontSize: AppSizer.fontSize16,
            ),
            SizedBox(height: height * 0.007),
            const MyManropeText(
              text: AppStrings.calmCornerSubtitle,
              fontWeight: FontWeight.w600,
              color: AppColor.greyTextColor,
            ),
            SizedBox(height: height * 0.014),
            const MyManropeText(
              text: AppStrings.calmCornerSessions,
              color: AppColor.primaryColor2,
            ),
            SizedBox(height: height * 0.007),
            SizedBox(
              height: height * 0.04,
              child: CustomeButton(
                text: AppStrings.startButtonText.toUpperCase(),
                onPressed: () {
                  context.push(AppRoutes.fitnessCategoryScreen, extra: "5");
                },
                icon: Icon(
                  Icons.play_circle,
                  color: Colors.white,
                  size: width * 0.04,
                ),
                horizontalPadding: width * 0.04,
                verticalPadding: height * 0.00,
                borderRadius: width * 0.015,
                textSize: width * 0.032,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
