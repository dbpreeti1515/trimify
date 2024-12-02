import 'package:desa/features/home/controllers/home_controller.dart';
import 'package:desa/features/home/views/widgets/Info_card.dart';
import 'package:desa/features/home/views/widgets/LinearProgressIndicator.dart';
import 'package:desa/features/home/views/widgets/custome_listTile.dart';
import 'package:desa/features/home/views/widgets/dietSummeryList.dart';
import 'package:desa/features/home/views/widgets/home_appbar.dart';
import 'package:desa/features/home/views/widgets/home_quotes_section.dart';
import 'package:desa/features/home/views/widgets/home_water_section.dart';
import 'package:desa/features/home/views/widgets/water_intake_circle.dart';
import 'package:desa/features/progress/controllers/my_nutrition_diary_controller.dart';
import 'package:desa/features/static/bottomNavigationBar/controllers/bottom_navigation_bar_controller.dart';
import 'package:desa/utils/components/buttons/customeElevatedButton.dart';
import 'package:desa/utils/components/container/customeContiner.dart';
import 'package:desa/utils/components/error_display/erroe_dispaly.dart';
import 'package:desa/utils/components/text/app_text.dart';
import 'package:desa/utils/components/warning_dispaly.dart';
import 'package:desa/utils/constants/app_colors.dart';
import 'package:desa/utils/constants/app_sizer.dart';
import 'package:desa/utils/constants/app_strings.dart';
import 'package:desa/utils/constants/app_svg.dart';
import 'package:desa/utils/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

import 'package:google_fonts/google_fonts.dart';
import 'package:shimmer/shimmer.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});
  @override
  Widget build(BuildContext context) {
    final HomeController controller = Get.put(HomeController());
    controller.fetchBlogsCategoryList();
    controller.fetchSessionData();
    final size = MediaQuery.of(context).size;
    final height = size.height;
    final width = size.width;
    final spacer = SizedBox(height: height * 0.03);
    controller.fetchBlogsCategoryList();
    return Scaffold(
      appBar: _buildAppBar(width, height, context),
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
          _buildWaterMonitorCard(width, height, context, controller),
          spacer,
          _buildExerciseRoutineCard(width, height, controller),
          spacer,
          _buildCalmCornerCard(width, height, context),
          spacer,
          _buildDiscoverMoreCard(width, height, controller),
          spacer,
        ],
      ),
    );
  }

  AppBar _buildAppBar(double width, double height, BuildContext context) {
    return AppBar(
      elevation: 3,
      backgroundColor: Colors.white,
      surfaceTintColor: AppColor.appBackgroundColor,
      shadowColor: Colors.grey.withOpacity(0.2),
      automaticallyImplyLeading: false,
      title: InkWell(
        onTap: () {
          Get.find<BottomNavigationBarController>().selectedIndex.value = 4;
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            MySofiaSansText(
              text: AppStrings.helloText.toUpperCase(),
              fontSize: AppSizer.fontSize17,
              height: height * 0.001,
              fontWeight: FontWeight.w800,
            ),
            SizedBox(height: AppSizer.height * 0.005),
            MyManropeText(
              text: AppStrings.greeting,
              color: AppColor.greyTextColor,
              fontWeight: FontWeight.w600,
              fontSize: AppSizer.fontSize12,
            ),
          ],
        ),
      ),
      leadingWidth: width * 0.155,
      toolbarHeight: AppSizer.appBarHeight,
      leading: InkWell(
        onTap: () {
          Get.find<BottomNavigationBarController>().selectedIndex.value = 4;
        },
        child: Padding(
          padding: EdgeInsets.only(left: width * 0.045),
          child: SvgPicture.asset(
            AppSvg.profileIcon,
            fit: BoxFit.contain,
          ),
        ),
      ),
      actions: [
        IconButton(
          onPressed: () {
            context.push(AppRoutes.NOTIFICATION_SCREEN);
          },
          icon: SvgPicture.asset(AppSvg.notificationIcon),
        ),
        SizedBox(width: width * 0.015),
      ],
    );
  }

  Widget _buildMotivationCard(double width, double height) {
    return Center(
      child: CustomContainer(
        color: AppColor.cardBackGroundBlueColor,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            SizedBox(
              width: width * 0.55,
              child: Stack(
                children: [
                  Padding(
                    padding:
                        EdgeInsets.only(top: height * 0.04, left: width * 0.06),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          AppStrings.motivationTitle,
                          style: GoogleFonts.damion(
                            fontSize: width * 0.055,
                            fontWeight: FontWeight.w500,
                            fontStyle: FontStyle.normal,
                            color: AppColor.primaryColor1,
                          ),
                          textAlign: TextAlign.start,
                          overflow: TextOverflow.ellipsis,
                        ),
                        SizedBox(height: height * 0.015),
                        MyManropeText(
                          text: AppStrings.motivationText,
                          color: AppColor.darkGreyColor,
                          fontSize: AppSizer.fontSize15,
                          fontWeight: FontWeight.w600,
                        )
                      ],
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(
                      vertical: height * 0.03,
                      horizontal: width * 0.02,
                    ),
                    child: SvgPicture.asset(AppSvg.tuneIcon),
                  ),
                ],
              ),
            ),
            Image.asset(
              AppSvg.homeBanner1,
              height: height * 0.21,
              fit: BoxFit.fill,
            ),
          ],
        ),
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

  Widget _buildWaterMonitorCard(
      double width, double height, BuildContext context, var controller) {
    return CustomContainer(
      color: AppColor.cardBackGroundBlueColor,
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: width * 0.04,
          vertical: height * 0.02,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSectionHeader(
              AppStrings.waterMonitorTitle,
              AppStrings.viewReport,
              width,
              () {
                context.push(AppRoutes.waterMonitorScreen);
              },
            ),
            SizedBox(height: height * 0.007),
            SizedBox(
              width: width * 0.8,
              child: MyManropeText(
                text: AppStrings.waterMonitorSubtitle,
                color: AppColor.greyTextColor,
                fontSize: AppSizer.fontSize13,
              ),
            ),
            SizedBox(height: height * 0.03),
            Obx(() => Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children:
                      List.generate(controller.waterAmounts.length, (index) {
                    return GestureDetector(
                      onTap: () => controller.updateSelectedIndex(index),
                      child: WaterIntakeCircle(
                        waterAmount: controller.waterAmounts[index],
                        isSelected: controller.selectedIndex.value == index,
                      ),
                    );
                  }),
                )),
            SizedBox(height: height * 0.03),
            const LinearProgressExample(),
            SizedBox(height: height * 0.03),
            _buildRecordWaterButton(width, controller),
          ],
        ),
      ),
    );
  }

  Widget _buildExerciseRoutineCard(
      double width, double height, HomeController controller) {
    return CustomContainer(
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: width * 0.04,
          vertical: height * 0.02,
        ),
        child: Obx(() {
          if (controller.isLoadingSession.value) {
            // Show shimmer effect when loading
            return _buildShimmerList(width, height);
          } else if (controller.errorMessageSession.value.isNotEmpty) {
            // Show error message if there's an error
            return ErrorDisplay(
              errorMessage: controller.errorMessageSession.value,
              onTap: () => controller.fetchSessionData(),
              boxHeight: height * 0.43,
// Retry on tap
            );
          } else if (controller.sessionData.value?.data?.sessions == null ||
              controller.sessionData.value?.data?.sessions?.isEmpty == true) {
            // No data available
            return WarningDisplay(
              warningMessage: "No sessions available.",
              boxHeight: height * 0.43,
            );
          } else {
            // Data rendering state
            final workoutSessions =
                controller.sessionData.value!.data!.sessions;
            final isExpanded = controller.isExpanded.value;
            final remainingItemCount = workoutSessions!.length - 4;

            // Calculate the number of items based on the expanded state
            int calculateItemCount() {
              return isExpanded
                  ? workoutSessions.length + 1
                  : (workoutSessions.length > 4 ? 5 : workoutSessions.length);
            }

            bool shouldShowViewMoreButton(int index) =>
                !isExpanded && index == 4 && workoutSessions.length > 4;

            bool shouldShowShowLessButton(int index) =>
                isExpanded && index == workoutSessions.length;

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                MyManropeText(
                  text: controller.sessionData.value?.data?.heading ?? '',
                  fontWeight: FontWeight.w800,
                  fontSize: AppSizer.fontSize18,
                ),
                SizedBox(height: height * 0.007),
                MyManropeText(
                  text: controller.sessionData.value?.data?.subHeading ?? '',
                  color: AppColor.greyTextColor,
                  fontSize: AppSizer.fontSize13,
                ),
                SizedBox(height: height * 0.02),
                ListView.builder(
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
                          iconPath: session.image ?? '',
                          // Fallback icon path
                          title: session.title ?? 'Untitled Session',
                          // Fallback text
                          subtitle: session.description ??
                              'No description available.',
                          onTap: () => context.push(
                            AppRoutes.fitnessSessionScreen,
                            extra: session.id.toString(),
                          ),
                        ),
                        Divider()
                      ],
                    );
                  },
                ),
              ],
            );
          }
        }),
      ),
    );
  }

// Shimmer effect for loading state
  Widget _buildShimmerList(double width, double height) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Shimmer.fromColors(
          baseColor: Colors.grey[300]!,
          highlightColor: Colors.grey[100]!,
          child: Container(
            width: AppRes.width * 0.6, // Adjust width for heading
            height: height * 0.03,
            margin: EdgeInsets.only(bottom: height * 0.01),
            decoration: BoxDecoration(
              color: Colors.grey[300],
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        ),
        // Shimmer for subheading
        Shimmer.fromColors(
          baseColor: Colors.grey[300]!,
          highlightColor: Colors.grey[100]!,
          child: Container(
            width: AppRes.width * 0.45, // Adjust width for heading
            height: height * 0.02,
            margin: EdgeInsets.only(bottom: height * 0.01),
            decoration: BoxDecoration(
              color: Colors.grey[300],
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        ),
        ListView.builder(
          physics: const NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          itemCount: 3,
          // Display a few dummy items during loading
          padding: EdgeInsets.zero,
          itemBuilder: (context, index) {
            return Padding(
              padding: EdgeInsets.symmetric(vertical: height * 0.01),
              child: Shimmer.fromColors(
                baseColor: Colors.grey[300]!,
                highlightColor: Colors.grey[100]!,
                child: Container(
                  height: height * 0.1,
                  decoration: BoxDecoration(
                    color: Colors.grey[300],
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            );
          },
        ),
      ],
    );
  }

  // Widget _buildExerciseRoutineCard(
  //     double width, double height, HomeController controller) {
  //   return CustomContainer(
  //     child: Padding(
  //       padding: EdgeInsets.symmetric(
  //         horizontal: width * 0.04,
  //         vertical: height * 0.02,
  //       ),
  //       child: Column(
  //         crossAxisAlignment: CrossAxisAlignment.start,
  //         children: [
  //           MyManropeText(
  //             text: controller.sessionData.value!.data!.heading??'',
  //             fontWeight: FontWeight.w800,
  //             fontSize: AppSizer.fontSize18,
  //           ),
  //           SizedBox(height: height * 0.007),
  //           MyManropeText(
  //             text: controller.sessionData.value!.data!.subHeading??'',
  //             color: AppColor.greyTextColor,
  //             fontSize: AppSizer.fontSize13,
  //           ),
  //           SizedBox(height: height * 0.02),
  //           Obx(() {
  //             final workoutSessions = controller.sessionData.value!.data!.sessions;
  //             final isExpanded = controller.isExpanded.value;
  //             final remainingItemCount = workoutSessions!.length - 4;
  //             // Determine the item count based on expanded/collapsed state
  //             int calculateItemCount() {
  //               return isExpanded
  //                   ? workoutSessions.length + 1
  //                   : (workoutSessions.length > 4 ? 5 : workoutSessions.length);
  //             }
  //
  //             bool shouldShowViewMoreButton(int index) =>
  //                 !isExpanded && index == 4 && workoutSessions.length > 4;
  //
  //             bool shouldShowShowLessButton(int index) =>
  //                 isExpanded && index == workoutSessions.length;
  //
  //             return ListView.builder(
  //               physics: const NeverScrollableScrollPhysics(),
  //               shrinkWrap: true,
  //               itemCount: calculateItemCount(),
  //               padding: EdgeInsets.zero,
  //               itemBuilder: (context, index) {
  //                 // Display the "View More" button
  //                 if (shouldShowViewMoreButton(index)) {
  //                   return ActionListTile(
  //                     title: '+ $remainingItemCount More Activities',
  //                     onTap: () => controller.isExpanded.value = true,
  //                     iconSize: width * 0.035,
  //                   );
  //                 }
  //                 // Display the "Show Less" button
  //                 if (shouldShowShowLessButton(index)) {
  //                   return ActionListTile(
  //                     title: 'Show less',
  //                     onTap: () => controller.isExpanded.value = false,
  //                     iconSize: width * 0.035,
  //                   );
  //                 }
  //
  //                 // Display the workout session item
  //                 final session = workoutSessions[index];
  //                 return Column(
  //                   children: [
  //                     CustomListTile(
  //                       iconPath: "session.iconPath",
  //                       title: session.title!,
  //                       subtitle: session.description!,
  //                       onTap: () {
  //                         // context.push(AppRoutes.fitnessSessionScreen);
  //                         // Define action on tap
  //                       },
  //                     ),
  //                     Divider()
  //                   ],
  //                 );
  //               },
  //             );
  //           }),
  //         ],
  //       ),
  //     ),
  //   );
  // }

// Shimmer effect for loading state
  Widget _buildShimmerList(double width, double height) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Shimmer.fromColors(
          baseColor: Colors.grey[300]!,
          highlightColor: Colors.grey[100]!,
          child: Container(
            width: AppRes.width * 0.6, // Adjust width for heading
            height: height * 0.03,
            margin: EdgeInsets.only(bottom: height * 0.01),
            decoration: BoxDecoration(
              color: Colors.grey[300],
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        ),
        // Shimmer for subheading
        Shimmer.fromColors(
          baseColor: Colors.grey[300]!,
          highlightColor: Colors.grey[100]!,
          child: Container(
            width: AppRes.width * 0.45, // Adjust width for heading
            height: height * 0.02,
            margin: EdgeInsets.only(bottom: height * 0.01),
            decoration: BoxDecoration(
              color: Colors.grey[300],
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        ),
        ListView.builder(
          physics: const NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          itemCount: 3,
          // Display a few dummy items during loading
          padding: EdgeInsets.zero,
          itemBuilder: (context, index) {
            return Padding(
              padding: EdgeInsets.symmetric(vertical: height * 0.01),
              child: Shimmer.fromColors(
                baseColor: Colors.grey[300]!,
                highlightColor: Colors.grey[100]!,
                child: Container(
                  height: height * 0.1,
                  decoration: BoxDecoration(
                    color: Colors.grey[300],
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            );
          },
        ),
      ],
    );
  }

  // Widget _buildExerciseRoutineCard(
  //     double width, double height, HomeController controller) {
  //   return CustomContainer(
  //     child: Padding(
  //       padding: EdgeInsets.symmetric(
  //         horizontal: width * 0.04,
  //         vertical: height * 0.02,
  //       ),
  //       child: Column(
  //         crossAxisAlignment: CrossAxisAlignment.start,
  //         children: [
  //           MyManropeText(
  //             text: controller.sessionData.value!.data!.heading??'',
  //             fontWeight: FontWeight.w800,
  //             fontSize: AppSizer.fontSize18,
  //           ),
  //           SizedBox(height: height * 0.007),
  //           MyManropeText(
  //             text: controller.sessionData.value!.data!.subHeading??'',
  //             color: AppColor.greyTextColor,
  //             fontSize: AppSizer.fontSize13,
  //           ),
  //           SizedBox(height: height * 0.02),
  //           Obx(() {
  //             final workoutSessions = controller.sessionData.value!.data!.sessions;
  //             final isExpanded = controller.isExpanded.value;
  //             final remainingItemCount = workoutSessions!.length - 4;
  //             // Determine the item count based on expanded/collapsed state
  //             int calculateItemCount() {
  //               return isExpanded
  //                   ? workoutSessions.length + 1
  //                   : (workoutSessions.length > 4 ? 5 : workoutSessions.length);
  //             }
  //
  //             bool shouldShowViewMoreButton(int index) =>
  //                 !isExpanded && index == 4 && workoutSessions.length > 4;
  //
  //             bool shouldShowShowLessButton(int index) =>
  //                 isExpanded && index == workoutSessions.length;
  //
  //             return ListView.builder(
  //               physics: const NeverScrollableScrollPhysics(),
  //               shrinkWrap: true,
  //               itemCount: calculateItemCount(),
  //               padding: EdgeInsets.zero,
  //               itemBuilder: (context, index) {
  //                 // Display the "View More" button
  //                 if (shouldShowViewMoreButton(index)) {
  //                   return ActionListTile(
  //                     title: '+ $remainingItemCount More Activities',
  //                     onTap: () => controller.isExpanded.value = true,
  //                     iconSize: width * 0.035,
  //                   );
  //                 }
  //                 // Display the "Show Less" button
  //                 if (shouldShowShowLessButton(index)) {
  //                   return ActionListTile(
  //                     title: 'Show less',
  //                     onTap: () => controller.isExpanded.value = false,
  //                     iconSize: width * 0.035,
  //                   );
  //                 }
  //
  //                 // Display the workout session item
  //                 final session = workoutSessions[index];
  //                 return Column(
  //                   children: [
  //                     CustomListTile(
  //                       iconPath: "session.iconPath",
  //                       title: session.title!,
  //                       subtitle: session.description!,
  //                       onTap: () {
  //                         // context.push(AppRoutes.fitnessSessionScreen);
  //                         // Define action on tap
  //                       },
  //                     ),
  //                     Divider()
  //                   ],
  //                 );
  //               },
  //             );
  //           }),
  //         ],
  //       ),
  //     ),
  //   );
  // }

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

  Widget _buildDiscoverMoreCard(double width, double height, var controller) {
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
            _buildGridInfoCards(width, height, controller),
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

  Widget _buildRecordWaterButton(double width, var controller) {
    return Obx(
      () => Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          CustomeButton(
            text: AppStrings.recordWaterButtonText.toUpperCase(),
            colour: controller.selectedIndex.value == -1
                ? AppColor.primaryColor4
                : null,
            textColour: controller.selectedIndex.value == -1
                ? AppColor.primaryColor1
                : null,
            onPressed: () {},
            horizontalPadding: width * 0.035,
            verticalPadding: AppSizer.height * 0.001,
            transparent: controller.selectedIndex.value != -1,
            borderRadius: width * 0.012,
            borderWidth: width * 0.002,
            textSize: AppSizer.fontSize10,
          ),
        ],
      ),
    );
  }

  Widget _buildGridInfoCards(
      double width, double height, HomeController controller) {
    return Obx(() {
      if (controller.isLoading.value) {
        // Show shimmer effect while loading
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
          // Number of shimmer placeholders
          itemBuilder: (context, index) {
            return Shimmer.fromColors(
              baseColor: Colors.grey[300]!,
              highlightColor: Colors.grey[100]!,
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(8),
                ),
                margin: EdgeInsets.symmetric(horizontal: width * 0.01),
              ),
            );
          },
        );
      } else if (controller.errorMessage.isNotEmpty) {
        // Show error message if there's an error
        return ErrorDisplay(
            onTap: controller.fetchBlogsCategoryList,
            errorMessage: controller.errorMessage.value,
            boxHeight: height * 0.25);
      } else if (controller.blogCategoryList.value?.data == null ||
          controller.blogCategoryList.value!.data!.isEmpty) {
        // Show "No Data" message when the list is empty
        return WarningDisplay(
          boxHeight: height * 0.2,
        );
      } else {
        // Show actual grid when data is loaded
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
          itemCount: controller.blogCategoryList.value!.data!.length,
          itemBuilder: (context, index) {
            final category = controller.blogCategoryList.value!.data![index];
            return InkWell(
              onTap: () {
                context.push(
                  AppRoutes.DISCOVER_MORE_SCREEN,
                  extra: {
                    'id': category.id.toString()
                  }, // Pass the id as an extra argument
                );
              },
              child: InfoCard(
                iconPath: category.image!,
                title: category.title!,
                description: category.description!,
              ),
            );
          },
        );
      }
    });
  }

  //
  // Widget _buildGridInfoCards(
  //
  //     double width, double height, HomeController controller) {
  //   return Obx(() {
  //     if (controller.isLoading.value) {
  //       // Show shimmer effect while loading
  //       return GridView.builder(
  //         physics: const NeverScrollableScrollPhysics(),
  //         shrinkWrap: true,
  //         padding: EdgeInsets.all(width * 0.02),
  //         gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
  //           crossAxisCount: 2,
  //           crossAxisSpacing: width * 0.045,
  //           mainAxisSpacing: height * 0.02,
  //           childAspectRatio: width / (height * 0.445),
  //         ),
  //         itemCount: 4, // Number of shimmer placeholders
  //         itemBuilder: (context, index) {
  //           return Shimmer.fromColors(
  //             baseColor: Colors.grey[300]!,
  //             highlightColor: Colors.grey[100]!,
  //             child: Container(
  //               decoration: BoxDecoration(
  //                 color: Colors.grey[300],
  //                 borderRadius: BorderRadius.circular(8),
  //               ),
  //               margin: EdgeInsets.symmetric(horizontal: width * 0.01),
  //             ),
  //           );
  //         },
  //       );
  //     } else if (controller.blogCategoryList.value?.data == null ||
  //         controller.blogCategoryList.value!.data!.isEmpty) {
  //       // Show "No Data" message when the list is empty
  //       return Center(
  //         child: Text(
  //           "No Categories Found",
  //           style: TextStyle(
  //             fontSize: width * 0.04,
  //             color: Colors.grey,
  //           ),
  //         ),
  //       );
  //     } else {
  //       // Show actual grid when data is loaded
  //       return GridView.builder(
  //         physics: const NeverScrollableScrollPhysics(),
  //         shrinkWrap: true,
  //         padding: EdgeInsets.all(width * 0.02),
  //         gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
  //           crossAxisCount: 2,
  //           crossAxisSpacing: width * 0.045,
  //           mainAxisSpacing: height * 0.02,
  //           childAspectRatio: width / (height * 0.445),
  //         ),
  //         itemCount: controller.blogCategoryList.value!.data!.length,
  //         itemBuilder: (context, index) {
  //           return InkWell(
  //             onTap: () {
  //               // context.push(AppRoutes.DISCOVER_MORE_SCREEN);
  //               context.push(
  //                 AppRoutes.DISCOVER_MORE_SCREEN,
  //                 extra: {'id': controller.blogCategoryList.value!.data![index].id.toString()},  // Pass the id as an extra argument
  //               );
  //             },
  //             child: InfoCard(
  //               iconPath: controller.blogCategoryList.value!.data![index].image!,
  //               title: controller.blogCategoryList.value!.data![index].title!,
  //               description:
  //               controller.blogCategoryList.value!.data![index].description!,
  //             ),
  //           );
  //         },
  //       );
  //     }
  //   });
  // }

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
                  context.push(AppRoutes.fitnessCategoryScreen);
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
// import 'package:desa/features/authentication/controllers/auth_controller.dart';
// import 'package:desa/features/home/controllers/home_controller.dart';
// import 'package:desa/features/home/views/widgets/Info_card.dart';
// import 'package:desa/features/home/views/widgets/custome_listTile.dart';
// import 'package:desa/features/home/views/widgets/dietSummeryList.dart';
// import 'package:desa/features/home/views/widgets/home_appbar.dart';
// import 'package:desa/features/home/views/widgets/water_intake_circle.dart';
// import 'package:desa/features/static/bottomNavigationBar/controllers/bottom_navigation_bar_controller.dart';
// import 'package:desa/utils/components/buttons/customeElevatedButton.dart';
// import 'package:desa/utils/components/container/customeContiner.dart';
// import 'package:desa/utils/components/image/app_cache_image.dart';
// import 'package:desa/utils/components/text/app_text.dart';
// import 'package:desa/utils/constants/app_colors.dart';
// import 'package:desa/utils/constants/app_sizer.dart';
// import 'package:desa/utils/constants/app_strings.dart';
// import 'package:desa/utils/constants/app_svg.dart';
// import 'package:desa/utils/routes/app_pages.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_svg/flutter_svg.dart';
// import 'package:get/get.dart';
// import 'package:go_router/go_router.dart';
// import 'package:google_fonts/google_fonts.dart';
// import '../widgets/LinearProgressIndicator.dart';
//
// class HomeView extends StatelessWidget {
//   HomeView({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     final controller = Get.put(HomeController());
//     final size = MediaQuery.of(context).size;
//     final height = size.height;
//     final width = size.width;
//     final spacer = SizedBox(height: height * 0.03);
//
//     return Scaffold(
//       appBar: PreferredSize(
//         preferredSize: Size.fromHeight(AppSizer.appBarHeight),
//         child: const HomeAppBar(),
//       ),
//       body: ListView(
//         padding: EdgeInsets.symmetric(
//           vertical: height * 0.02,
//           horizontal: AppSizer.horizontal15,
//         ),
//         physics: const BouncingScrollPhysics(),
//         children: [
//           _buildMotivationCard(width, height),
//           spacer,
//           _buildDietSummaryCard(width, height, context),
//           spacer,
//           _buildWaterMonitorCard(width, height, context),
//           spacer,
//           _buildExerciseRoutineCard(width, height),
//           spacer,
//           _buildCalmCornerCard(width, height, context),
//           spacer,
//           _buildDiscoverMoreCard(width, height),
//           spacer,
//         ],
//       ),
//     );
//   }
//
//   // AppBar _buildAppBar(double width, double height, BuildContext context) {
//   //   final authController = AuthController.instance;
//   //   final userFirstName = authController.user.name?.split(" ")[0].toUpperCase();
//   //   return AppBar(
//   //     elevation: 3,
//   //     backgroundColor: Colors.white,
//   //     surfaceTintColor: AppColor.appBackgroundColor,
//   //     shadowColor: Colors.grey.withOpacity(0.2),
//   //     automaticallyImplyLeading: false,
//   //     title: InkWell(
//   //       onTap: () {
//   //         Get.find<BottomNavigationBarController>().selectedIndex.value = 4;
//   //       },
//   //       child: Column(
//   //         crossAxisAlignment: CrossAxisAlignment.start,
//   //         children: [
//   //           MySofiaSansText(
//   //             text: "HELLO  ${userFirstName ?? ""}",
//   //             fontSize: AppSizer.fontSize17,
//   //             height: height * 0.001,
//   //             fontWeight: FontWeight.w800,
//   //           ),
//   //           SizedBox(height: AppSizer.height * 0.005),
//   //           MyManropeText(
//   //             text: AppStrings.greeting,
//   //             color: AppColor.greyTextColor,
//   //             fontWeight: FontWeight.w600,
//   //             fontSize: AppSizer.fontSize12,
//   //           ),
//   //         ],
//   //       ),
//   //     ),
//   //     //   leadingWidth: width * 0.155,
//   //     toolbarHeight: AppSizer.appBarHeight,
//   //     leading: InkWell(
//   //       onTap: () {
//   //         Get.find<BottomNavigationBarController>().selectedIndex.value = 4;
//   //       },
//   //       child: Padding(
//   //         padding: const EdgeInsets.only(left: 10, top: 10, bottom: 10),
//   //         child: Center(
//   //             child: AppCacheImage(
//   //           image: authController.user.profileImage ?? "",
//   //           isCircular: true,
//   //           isNetworkImage: true,
//   //           errorWidget: SvgPicture.asset(
//   //             AppSvg.profileIcon,
//   //             fit: BoxFit.contain,
//   //           ),
//   //         )),
//   //       ),
//   //     ),
//   //     actions: [
//   //       IconButton(
//   //         onPressed: () {
//   //           context.push(AppRoutes.NOTIFICATION_SCREEN);
//   //         },
//   //         icon: SvgPicture.asset(AppSvg.notificationIcon),
//   //       ),
//   //       SizedBox(width: width * 0.015),
//   //     ],
//   //   );
//   // }
//
//   Widget _buildMotivationCard(double width, double height) {
//     return Center(
//       child: CustomContainer(
//         color: AppColor.cardBackGroundBlueColor,
//         child: Row(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           children: [
//             SizedBox(
//               width: width * 0.55,
//               child: Stack(
//                 children: [
//                   Padding(
//                     padding:
//                         EdgeInsets.only(top: height * 0.04, left: width * 0.06),
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Text(
//                           AppStrings.motivationTitle,
//                           style: GoogleFonts.damion(
//                             fontSize: width * 0.055,
//                             fontWeight: FontWeight.w500,
//                             fontStyle: FontStyle.normal,
//                             color: AppColor.primaryColor1,
//                           ),
//                           textAlign: TextAlign.start,
//                           overflow: TextOverflow.ellipsis,
//                         ),
//                         SizedBox(height: height * 0.015),
//                         MyManropeText(
//                           text: AppStrings.motivationText,
//                           color: AppColor.darkGreyColor,
//                           fontSize: AppSizer.fontSize15,
//                           fontWeight: FontWeight.w600,
//                         )
//                       ],
//                     ),
//                   ),
//                   Padding(
//                     padding: EdgeInsets.symmetric(
//                       vertical: height * 0.03,
//                       horizontal: width * 0.02,
//                     ),
//                     child: SvgPicture.asset(AppSvg.tuneIcon),
//                   ),
//                 ],
//               ),
//             ),
//             Image.asset(
//               AppSvg.homeBanner1,
//               height: height * 0.21,
//               fit: BoxFit.fill,
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget _buildDietSummaryCard(
//       double width, double height, BuildContext context) {
//     return CustomContainer(
//       child: Padding(
//         padding: EdgeInsets.symmetric(
//           horizontal: width * 0.04,
//           vertical: height * 0.02,
//         ),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             _buildSectionHeader(
//               AppStrings.dietSummaryTitle,
//               AppStrings.viewReport,
//               width,
//               () {
//                 context.push(AppRoutes.myNutritionDiaryScreen);
//               },
//             ),
//             SizedBox(height: height * 0.007),
//             MyManropeText(
//               text: AppStrings.dietSummarySubtitle,
//               color: AppColor.greyTextColor,
//               fontSize: AppSizer.fontSize13,
//             ),
//             SizedBox(height: height * 0.03),
//             DietSummaryList(),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget _buildWaterMonitorCard(
//     double width,
//     double height,
//     BuildContext context,
//   ) {
//     final controller = HomeController.instance;
//     return CustomContainer(
//       color: AppColor.cardBackGroundBlueColor,
//       child: Padding(
//         padding: EdgeInsets.symmetric(
//           horizontal: width * 0.04,
//           vertical: height * 0.02,
//         ),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             _buildSectionHeader(
//               AppStrings.waterMonitorTitle,
//               AppStrings.viewReport,
//               width,
//               () {
//                 context.push(AppRoutes.waterMonitorScreen);
//               },
//             ),
//             SizedBox(height: height * 0.007),
//             SizedBox(
//               width: width * 0.8,
//               child: MyManropeText(
//                 text: AppStrings.waterMonitorSubtitle,
//                 color: AppColor.greyTextColor,
//                 fontSize: AppSizer.fontSize13,
//               ),
//             ),
//             SizedBox(height: height * 0.03),
//             Obx(() => Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children:
//                       List.generate(controller.waterAmounts.length, (index) {
//                     return GestureDetector(
//                       onTap: () => controller.updateSelectedIndex(index),
//                       child: WaterIntakeCircle(
//                         waterAmount: controller.waterAmounts[index],
//                         isSelected: controller.selectedIndex.value == index,
//                       ),
//                     );
//                   }),
//                 )),
//             SizedBox(height: height * 0.03),
//             const LinearProgressExample(progressValue: 50),
//             SizedBox(height: height * 0.03),
//             _buildRecordWaterButton(width),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget _buildExerciseRoutineCard(double width, double height) {
//     final controller = HomeController.instance;
//     return CustomContainer(
//       child: Padding(
//         padding: EdgeInsets.symmetric(
//           horizontal: width * 0.04,
//           vertical: height * 0.02,
//         ),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             MyManropeText(
//               text: AppStrings.exerciseRoutineTitle,
//               fontWeight: FontWeight.w800,
//               fontSize: AppSizer.fontSize18,
//             ),
//             SizedBox(height: height * 0.007),
//             MyManropeText(
//               text: AppStrings.exerciseRoutineSubtitle,
//               color: AppColor.greyTextColor,
//               fontSize: AppSizer.fontSize13,
//             ),
//             SizedBox(height: height * 0.02),
//             Obx(() {
//               final workoutSessions = controller.workoutSessions;
//               final isExpanded = controller.isExpanded.value;
//               final remainingItemCount = workoutSessions.length - 4;
//
//               // Determine the item count based on expanded/collapsed state
//               int calculateItemCount() {
//                 return isExpanded
//                     ? workoutSessions.length + 1
//                     : (workoutSessions.length > 4 ? 5 : workoutSessions.length);
//               }
//
//               bool shouldShowViewMoreButton(int index) =>
//                   !isExpanded && index == 4 && workoutSessions.length > 4;
//
//               bool shouldShowShowLessButton(int index) =>
//                   isExpanded && index == workoutSessions.length;
//
//               return ListView.builder(
//                 physics: const NeverScrollableScrollPhysics(),
//                 shrinkWrap: true,
//                 itemCount: calculateItemCount(),
//                 padding: EdgeInsets.zero,
//                 itemBuilder: (context, index) {
//                   // Display the "View More" button
//                   if (shouldShowViewMoreButton(index)) {
//                     return ActionListTile(
//                       title: '+ $remainingItemCount More Activities',
//                       onTap: () => controller.isExpanded.value = true,
//                       iconSize: width * 0.035,
//                     );
//                   }
//                   // Display the "Show Less" button
//                   if (shouldShowShowLessButton(index)) {
//                     return ActionListTile(
//                       title: 'Show less',
//                       onTap: () => controller.isExpanded.value = false,
//                       iconSize: width * 0.035,
//                     );
//                   }
//
//                   // Display the workout session item
//                   final session = workoutSessions[index];
//                   return Column(
//                     children: [
//                       CustomListTile(
//                         iconPath: session.iconPath,
//                         title: session.title,
//                         subtitle: '${session.time} • ${session.kcal}',
//                         onTap: () {
//                           context.push(AppRoutes.fitnessSessionScreen);
//                           // Define action on tap
//                         },
//                       ),
//                       Divider()
//                     ],
//                   );
//                 },
//               );
//             }),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget _buildCalmCornerCard(
//       double width, double height, BuildContext context) {
//     return Center(
//       child: CustomContainer(
//         color: AppColor.cardBackGroundBlueColor,
//         child: Row(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           children: [
//             _buildCalmCornerDetails(width, height, context),
//             Image.asset(
//               AppSvg.homeBanner2,
//               width: width * 0.48,
//               // height: height * 0.185,
//               fit: BoxFit.cover,
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget _buildDiscoverMoreCard(double width, double height) {
//     return CustomContainer(
//       child: Padding(
//         padding: EdgeInsets.symmetric(
//             horizontal: width * 0.04, vertical: height * 0.02),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             MyManropeText(
//               text: AppStrings.discoverMoreTitle,
//               fontWeight: FontWeight.w800,
//               fontSize: AppSizer.fontSize18,
//             ),
//             SizedBox(height: height * 0.005),
//             MyManropeText(
//               text: AppStrings.discoverMoreSubtitle,
//               color: AppColor.greyTextColor,
//               fontSize: AppSizer.fontSize13,
//             ),
//             SizedBox(height: height * 0.03),
//             _buildGridInfoCards(width, height),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget _buildSectionHeader(
//       String title, String actionText, double width, VoidCallback ontap) {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//       children: [
//         MyManropeText(
//           text: title,
//           fontWeight: FontWeight.w800,
//           fontSize: AppSizer.fontSize18,
//           height: 0,
//         ),
//         InkWell(
//           onTap: ontap,
//           child: Padding(
//             padding: const EdgeInsets.all(4),
//             child: MyManropeText(
//               text: actionText,
//               fontWeight: FontWeight.w800,
//               fontSize: AppSizer.fontSize11,
//               color: AppColor.primaryColor2,
//             ),
//           ),
//         ),
//       ],
//     );
//   }
//
//   Widget _buildRecordWaterButton(double width) {
//     final controller = HomeController.instance;
//     return Obx(
//       () => Row(
//         mainAxisAlignment: MainAxisAlignment.end,
//         children: [
//           CustomeButton(
//             text: AppStrings.recordWaterButtonText.toUpperCase(),
//             colour: controller.selectedIndex.value == -1
//                 ? AppColor.primaryColor4
//                 : null,
//             textColour: controller.selectedIndex.value == -1
//                 ? AppColor.primaryColor1
//                 : null,
//             onPressed: () {},
//             horizontalPadding: width * 0.035,
//             verticalPadding: AppSizer.height * 0.001,
//             transparent: controller.selectedIndex.value != -1,
//             borderRadius: width * 0.012,
//             borderWidth: width * 0.002,
//             textSize: AppSizer.fontSize10,
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildGridInfoCards(double width, double height) {
//     final controller = HomeController.instance;
//     return GridView.builder(
//       physics: const NeverScrollableScrollPhysics(),
//       shrinkWrap: true,
//       padding: EdgeInsets.all(width * 0.02),
//       gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//         crossAxisCount: 2,
//         crossAxisSpacing: width * 0.045,
//         mainAxisSpacing: height * 0.02,
//         childAspectRatio: width / (height * 0.445),
//       ),
//       itemCount: 4,
//       itemBuilder: (context, index) {
//         final cardData = controller.infoCardData[index];
//         return InkWell(
//           onTap: () {
//             context.push(AppRoutes.DISCOVER_MORE_SCREEN);
//           },
//           child: InfoCard(
//             iconPath: cardData['iconPath']!,
//             title: cardData['title']!,
//             description: cardData['description']!,
//           ),
//         );
//       },
//     );
//   }
//
//   Widget _buildCalmCornerDetails(
//       double width, double height, BuildContext context) {
//     return Padding(
//       padding: EdgeInsets.symmetric(
//         horizontal: width * 0.045,
//         vertical: height * 0.015,
//       ),
//       child: SizedBox(
//         width: width * 0.35,
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             MyManropeText(
//               text: AppStrings.calmCornerTitle,
//               fontWeight: FontWeight.w900,
//               fontSize: AppSizer.fontSize16,
//             ),
//             SizedBox(height: height * 0.007),
//             const MyManropeText(
//               text: AppStrings.calmCornerSubtitle,
//               fontWeight: FontWeight.w600,
//               color: AppColor.greyTextColor,
//             ),
//             SizedBox(height: height * 0.014),
//             const MyManropeText(
//               text: AppStrings.calmCornerSessions,
//               color: AppColor.primaryColor2,
//             ),
//             SizedBox(height: height * 0.007),
//             SizedBox(
//               height: height * 0.04,
//               child: CustomeButton(
//                 text: AppStrings.startButtonText.toUpperCase(),
//                 onPressed: () {
//                   context.push(AppRoutes.fitnessCategoryScreen, extra: "5");
//                 },
//                 icon: Icon(
//                   Icons.play_circle,
//                   color: Colors.white,
//                   size: width * 0.04,
//                 ),
//                 horizontalPadding: width * 0.04,
//                 verticalPadding: height * 0.00,
//                 borderRadius: width * 0.015,
//                 textSize: width * 0.032,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
