// import 'package:desa/features/home/controllers/home_controller.dart';
// import 'package:desa/features/home/views/widgets/Info_card.dart';
// import 'package:desa/features/home/views/widgets/custome_listTile.dart';
// import 'package:desa/features/home/views/widgets/dietSummeryList.dart';
// import 'package:desa/features/home/views/widgets/water_intake_circle.dart';
// import 'package:desa/features/static/bottomNavigationBar/controllers/bottom_navigation_bar_controller.dart';
// import 'package:desa/utils/components/buttons/customeElevatedButton.dart';
// import 'package:desa/utils/components/container/customeContiner.dart';
// import 'package:desa/utils/components/error_display/erroe_dispaly.dart';
// import 'package:desa/utils/components/text/app_text.dart';
// import 'package:desa/utils/components/warning_dispaly.dart';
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
// import 'package:shimmer/shimmer.dart';
// import 'widgets/LinearProgressIndicator.dart';
//
// class HomeView extends StatelessWidget {
//   const HomeView({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     final HomeController controller = Get.put(HomeController());
//     controller.fetchBlogsCategoryList();
//     controller.fetchSessionData();
//     final size = MediaQuery.of(context).size;
//     final height = size.height;
//     final width = size.width;
//     final spacer = SizedBox(height: height * 0.03);
//
//     return Scaffold(
//       appBar: _buildAppBar(width, height, context),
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
//           _buildWaterMonitorCard(width, height, context, controller),
//           spacer,
//           _buildExerciseRoutineCard(width, height, controller),
//           spacer,
//           _buildCalmCornerCard(width, height, context),
//           spacer,
//           _buildDiscoverMoreCard(width, height, controller),
//           spacer,
//         ],
//       ),
//     );
//   }
//
//   AppBar _buildAppBar(double width, double height, BuildContext context) {
//     return AppBar(
//       elevation: 3,
//       backgroundColor: Colors.white,
//       surfaceTintColor: AppColor.appBackgroundColor,
//       shadowColor: Colors.grey.withOpacity(0.2),
//       automaticallyImplyLeading: false,
//       title: InkWell(
//         onTap: () {
//           Get.find<BottomNavigationBarController>().selectedIndex.value = 4;
//         },
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             MySofiaSansText(
//               text: AppStrings.helloText.toUpperCase(),
//               fontSize: AppSizer.fontSize17,
//               height: height * 0.001,
//               fontWeight: FontWeight.w800,
//             ),
//             SizedBox(height: AppSizer.height * 0.005),
//             MyManropeText(
//               text: AppStrings.greeting,
//               color: AppColor.greyTextColor,
//               fontWeight: FontWeight.w600,
//               fontSize: AppSizer.fontSize12,
//             ),
//           ],
//         ),
//       ),
//       leadingWidth: width * 0.155,
//       toolbarHeight: AppSizer.appBarHeight,
//       leading: InkWell(
//         onTap: () {
//           Get.find<BottomNavigationBarController>().selectedIndex.value = 4;
//         },
//         child: Padding(
//           padding: EdgeInsets.only(left: width * 0.045),
//           child: SvgPicture.asset(
//             AppSvg.profileIcon,
//             fit: BoxFit.contain,
//           ),
//         ),
//       ),
//       actions: [
//         IconButton(
//           onPressed: () {
//             context.push(AppRoutes.NOTIFICATION_SCREEN);
//           },
//           icon: SvgPicture.asset(AppSvg.notificationIcon),
//         ),
//         SizedBox(width: width * 0.015),
//       ],
//     );
//   }
//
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
//       double width, double height, BuildContext context, var controller) {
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
//             _buildRecordWaterButton(width, controller),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget _buildExerciseRoutineCard(
//       double width, double height, HomeController controller) {
//     return CustomContainer(
//       child: Padding(
//         padding: EdgeInsets.symmetric(
//           horizontal: width * 0.04,
//           vertical: height * 0.02,
//         ),
//         child: Obx(() {
//           if (controller.isLoadingSession.value) {
//             // Show shimmer effect when loading
//             return _buildShimmerList(width, height);
//           } else if (controller.errorMessageSession.value.isNotEmpty) {
//             // Show error message if there's an error
//             return ErrorDisplay(
//               errorMessage: controller.errorMessageSession.value,
//               onTap: () => controller.fetchSessionData(),
//               boxHeight: height*0.43,
// // Retry on tap
//             );
//           } else if (controller.sessionData.value?.data?.sessions == null ||
//               controller.sessionData.value?.data?.sessions?.isEmpty == true) {
//             // No data available
//             return  WarningDisplay(
//               warningMessage: "No sessions available.",
//               boxHeight: height*0.43,
//             );
//           } else {
//
//
//             // Data rendering state
//             final workoutSessions =
//                 controller.sessionData.value!.data!.sessions;
//             final isExpanded = controller.isExpanded.value;
//             final remainingItemCount = workoutSessions!.length - 4;
//
//             // Calculate the number of items based on the expanded state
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
//
//             return Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 MyManropeText(
//                   text: controller.sessionData.value?.data?.heading ?? '',
//                   fontWeight: FontWeight.w800,
//                   fontSize: AppSizer.fontSize18,
//                 ),
//                 SizedBox(height: height * 0.007),
//                 MyManropeText(
//                   text: controller.sessionData.value?.data?.subHeading ?? '',
//                   color: AppColor.greyTextColor,
//                   fontSize: AppSizer.fontSize13,
//                 ),
//                 SizedBox(height: height * 0.02),
//                 ListView.builder(
//                   physics: const NeverScrollableScrollPhysics(),
//                   shrinkWrap: true,
//                   itemCount: calculateItemCount(),
//                   padding: EdgeInsets.zero,
//                   itemBuilder: (context, index) {
//                     // Display the "View More" button
//                     if (shouldShowViewMoreButton(index)) {
//                       return ActionListTile(
//                         title: '+ $remainingItemCount More Activities',
//                         onTap: () => controller.isExpanded.value = true,
//                         iconSize: width * 0.035,
//                       );
//                     }
//                     // Display the "Show Less" button
//                     if (shouldShowShowLessButton(index)) {
//                       return ActionListTile(
//                         title: 'Show less',
//                         onTap: () => controller.isExpanded.value = false,
//                         iconSize: width * 0.035,
//                       );
//                     }
//
//                     // Display the workout session item
//                     final session = workoutSessions[index];
//                     return Column(
//                       children: [
//                         CustomListTile(
//                           iconPath: session.image ?? '',
//                           // Fallback icon path
//                           title: session.title ?? 'Untitled Session',
//                           // Fallback text
//                           subtitle: session.description ??
//                               'No description available.',
//                           onTap: () {
//                             // Handle session tap (e.g., navigate to detail screen)
//                           },
//                         ),
//                         Divider()
//                       ],
//                     );
//                   },
//                 ),
//               ],
//             );
//           }
//         }),
//       ),
//     );
//   }
//
//
// // Shimmer effect for loading state
//   Widget _buildShimmerList(double width, double height) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Shimmer.fromColors(
//           baseColor: Colors.grey[300]!,
//           highlightColor: Colors.grey[100]!,
//           child: Container(
//             width: AppRes.width*0.6, // Adjust width for heading
//             height: height * 0.03,
//             margin: EdgeInsets.only(bottom: height * 0.01),
//             decoration: BoxDecoration(
//               color: Colors.grey[300],
//               borderRadius: BorderRadius.circular(10),
//             ),
//           ),
//         ),
//         // Shimmer for subheading
//         Shimmer.fromColors(
//           baseColor: Colors.grey[300]!,
//           highlightColor: Colors.grey[100]!,
//           child: Container(
//             width: AppRes.width*0.45, // Adjust width for heading
//             height: height * 0.02,
//             margin: EdgeInsets.only(bottom: height * 0.01),
//             decoration: BoxDecoration(
//               color: Colors.grey[300],
//               borderRadius: BorderRadius.circular(10),
//             ),
//           ),
//         ),
//         ListView.builder(
//           physics: const NeverScrollableScrollPhysics(),
//           shrinkWrap: true,
//           itemCount: 3,
//           // Display a few dummy items during loading
//           padding: EdgeInsets.zero,
//           itemBuilder: (context, index) {
//             return Padding(
//               padding: EdgeInsets.symmetric(vertical: height * 0.01),
//               child: Shimmer.fromColors(
//                 baseColor: Colors.grey[300]!,
//                 highlightColor: Colors.grey[100]!,
//                 child: Container(
//                   height: height * 0.1,
//                   decoration: BoxDecoration(
//                     color: Colors.grey[300],
//                     borderRadius: BorderRadius.circular(10),
//                   ),
//                 ),
//               ),
//             );
//           },
//         ),
//       ],
//     );
//   }
//
//   // Widget _buildExerciseRoutineCard(
//   //     double width, double height, HomeController controller) {
//   //   return CustomContainer(
//   //     child: Padding(
//   //       padding: EdgeInsets.symmetric(
//   //         horizontal: width * 0.04,
//   //         vertical: height * 0.02,
//   //       ),
//   //       child: Column(
//   //         crossAxisAlignment: CrossAxisAlignment.start,
//   //         children: [
//   //           MyManropeText(
//   //             text: controller.sessionData.value!.data!.heading??'',
//   //             fontWeight: FontWeight.w800,
//   //             fontSize: AppSizer.fontSize18,
//   //           ),
//   //           SizedBox(height: height * 0.007),
//   //           MyManropeText(
//   //             text: controller.sessionData.value!.data!.subHeading??'',
//   //             color: AppColor.greyTextColor,
//   //             fontSize: AppSizer.fontSize13,
//   //           ),
//   //           SizedBox(height: height * 0.02),
//   //           Obx(() {
//   //             final workoutSessions = controller.sessionData.value!.data!.sessions;
//   //             final isExpanded = controller.isExpanded.value;
//   //             final remainingItemCount = workoutSessions!.length - 4;
//   //             // Determine the item count based on expanded/collapsed state
//   //             int calculateItemCount() {
//   //               return isExpanded
//   //                   ? workoutSessions.length + 1
//   //                   : (workoutSessions.length > 4 ? 5 : workoutSessions.length);
//   //             }
//   //
//   //             bool shouldShowViewMoreButton(int index) =>
//   //                 !isExpanded && index == 4 && workoutSessions.length > 4;
//   //
//   //             bool shouldShowShowLessButton(int index) =>
//   //                 isExpanded && index == workoutSessions.length;
//   //
//   //             return ListView.builder(
//   //               physics: const NeverScrollableScrollPhysics(),
//   //               shrinkWrap: true,
//   //               itemCount: calculateItemCount(),
//   //               padding: EdgeInsets.zero,
//   //               itemBuilder: (context, index) {
//   //                 // Display the "View More" button
//   //                 if (shouldShowViewMoreButton(index)) {
//   //                   return ActionListTile(
//   //                     title: '+ $remainingItemCount More Activities',
//   //                     onTap: () => controller.isExpanded.value = true,
//   //                     iconSize: width * 0.035,
//   //                   );
//   //                 }
//   //                 // Display the "Show Less" button
//   //                 if (shouldShowShowLessButton(index)) {
//   //                   return ActionListTile(
//   //                     title: 'Show less',
//   //                     onTap: () => controller.isExpanded.value = false,
//   //                     iconSize: width * 0.035,
//   //                   );
//   //                 }
//   //
//   //                 // Display the workout session item
//   //                 final session = workoutSessions[index];
//   //                 return Column(
//   //                   children: [
//   //                     CustomListTile(
//   //                       iconPath: "session.iconPath",
//   //                       title: session.title!,
//   //                       subtitle: session.description!,
//   //                       onTap: () {
//   //                         // context.push(AppRoutes.fitnessSessionScreen);
//   //                         // Define action on tap
//   //                       },
//   //                     ),
//   //                     Divider()
//   //                   ],
//   //                 );
//   //               },
//   //             );
//   //           }),
//   //         ],
//   //       ),
//   //     ),
//   //   );
//   // }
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
//   Widget _buildDiscoverMoreCard(double width, double height, var controller) {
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
//             _buildGridInfoCards(width, height, controller),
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
//   Widget _buildRecordWaterButton(double width, var controller) {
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
//   Widget _buildGridInfoCards(
//       double width, double height, HomeController controller) {
//     return Obx(() {
//       if (controller.isLoading.value) {
//         // Show shimmer effect while loading
//         return GridView.builder(
//           physics: const NeverScrollableScrollPhysics(),
//           shrinkWrap: true,
//           padding: EdgeInsets.all(width * 0.02),
//           gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//             crossAxisCount: 2,
//             crossAxisSpacing: width * 0.045,
//             mainAxisSpacing: height * 0.02,
//             childAspectRatio: width / (height * 0.445),
//           ),
//           itemCount: 4,
//           // Number of shimmer placeholders
//           itemBuilder: (context, index) {
//             return Shimmer.fromColors(
//               baseColor: Colors.grey[300]!,
//               highlightColor: Colors.grey[100]!,
//               child: Container(
//                 decoration: BoxDecoration(
//                   color: Colors.grey[300],
//                   borderRadius: BorderRadius.circular(8),
//                 ),
//                 margin: EdgeInsets.symmetric(horizontal: width * 0.01),
//               ),
//             );
//           },
//         );
//       } else if (controller.errorMessage.isNotEmpty) {
//         // Show error message if there's an error
//         return ErrorDisplay(
//             onTap: controller.fetchBlogsCategoryList,
//             errorMessage: controller.errorMessage.value,
//             boxHeight: height * 0.25);
//       } else if (controller.blogCategoryList.value?.data == null ||
//           controller.blogCategoryList.value!.data!.isEmpty) {
//         // Show "No Data" message when the list is empty
//         return WarningDisplay(
//           boxHeight: height * 0.2,
//         );
//       } else {
//         // Show actual grid when data is loaded
//         return GridView.builder(
//           physics: const NeverScrollableScrollPhysics(),
//           shrinkWrap: true,
//           padding: EdgeInsets.all(width * 0.02),
//           gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//             crossAxisCount: 2,
//             crossAxisSpacing: width * 0.045,
//             mainAxisSpacing: height * 0.02,
//             childAspectRatio: width / (height * 0.445),
//           ),
//           itemCount: controller.blogCategoryList.value!.data!.length,
//           itemBuilder: (context, index) {
//             final category = controller.blogCategoryList.value!.data![index];
//             return InkWell(
//               onTap: () {
//                 context.push(
//                   AppRoutes.DISCOVER_MORE_SCREEN,
//                   extra: {
//                     'id': category.id.toString()
//                   }, // Pass the id as an extra argument
//                 );
//               },
//               child: InfoCard(
//                 iconPath: category.image!,
//                 title: category.title!,
//                 description: category.description!,
//               ),
//             );
//           },
//         );
//       }
//     });
//   }
//
//   //
//   // Widget _buildGridInfoCards(
//   //
//   //     double width, double height, HomeController controller) {
//   //   return Obx(() {
//   //     if (controller.isLoading.value) {
//   //       // Show shimmer effect while loading
//   //       return GridView.builder(
//   //         physics: const NeverScrollableScrollPhysics(),
//   //         shrinkWrap: true,
//   //         padding: EdgeInsets.all(width * 0.02),
//   //         gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//   //           crossAxisCount: 2,
//   //           crossAxisSpacing: width * 0.045,
//   //           mainAxisSpacing: height * 0.02,
//   //           childAspectRatio: width / (height * 0.445),
//   //         ),
//   //         itemCount: 4, // Number of shimmer placeholders
//   //         itemBuilder: (context, index) {
//   //           return Shimmer.fromColors(
//   //             baseColor: Colors.grey[300]!,
//   //             highlightColor: Colors.grey[100]!,
//   //             child: Container(
//   //               decoration: BoxDecoration(
//   //                 color: Colors.grey[300],
//   //                 borderRadius: BorderRadius.circular(8),
//   //               ),
//   //               margin: EdgeInsets.symmetric(horizontal: width * 0.01),
//   //             ),
//   //           );
//   //         },
//   //       );
//   //     } else if (controller.blogCategoryList.value?.data == null ||
//   //         controller.blogCategoryList.value!.data!.isEmpty) {
//   //       // Show "No Data" message when the list is empty
//   //       return Center(
//   //         child: Text(
//   //           "No Categories Found",
//   //           style: TextStyle(
//   //             fontSize: width * 0.04,
//   //             color: Colors.grey,
//   //           ),
//   //         ),
//   //       );
//   //     } else {
//   //       // Show actual grid when data is loaded
//   //       return GridView.builder(
//   //         physics: const NeverScrollableScrollPhysics(),
//   //         shrinkWrap: true,
//   //         padding: EdgeInsets.all(width * 0.02),
//   //         gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//   //           crossAxisCount: 2,
//   //           crossAxisSpacing: width * 0.045,
//   //           mainAxisSpacing: height * 0.02,
//   //           childAspectRatio: width / (height * 0.445),
//   //         ),
//   //         itemCount: controller.blogCategoryList.value!.data!.length,
//   //         itemBuilder: (context, index) {
//   //           return InkWell(
//   //             onTap: () {
//   //               // context.push(AppRoutes.DISCOVER_MORE_SCREEN);
//   //               context.push(
//   //                 AppRoutes.DISCOVER_MORE_SCREEN,
//   //                 extra: {'id': controller.blogCategoryList.value!.data![index].id.toString()},  // Pass the id as an extra argument
//   //               );
//   //             },
//   //             child: InfoCard(
//   //               iconPath: controller.blogCategoryList.value!.data![index].image!,
//   //               title: controller.blogCategoryList.value!.data![index].title!,
//   //               description:
//   //               controller.blogCategoryList.value!.data![index].description!,
//   //             ),
//   //           );
//   //         },
//   //       );
//   //     }
//   //   });
//   // }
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
//                   context.push(AppRoutes.fitnessCategoryScreen);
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
//
// // class HomeView extends StatelessWidget {
// //   HomeView({super.key});
// //
// //   final HomeController controller = Get.put(HomeController());
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     final size = MediaQuery.of(context).size;
// //     final height = size.height;
// //     final width = size.width;
// //
// //     return Scaffold(
// //       backgroundColor: AppColor.appBackgroundColor,
// //       appBar: _buildAppBar(width, height),
// //       body: ListView(
// //         padding: EdgeInsets.symmetric(
// //             vertical: height * 0.015, horizontal: width * 0.04),
// //         children: [
// //           _buildMotivationCard(width, height),
// //           SizedBox(height: height * 0.025),
// //           _buildDietSummaryCard(width, height),
// //           SizedBox(height: height * 0.02),
// //           _buildWaterMonitorCard(width, height),
// //           SizedBox(height: height * 0.02),
// //           _buildExerciseRoutineCard(width, height),
// //           SizedBox(height: height * 0.02),
// //           _buildCalmCornerCard(width, height),
// //           SizedBox(height: height * 0.02),
// //           _buildDiscoverMoreCard(width, height),
// //           SizedBox(height: height * 0.05),
// //         ],
// //       ),
// //     );
// //   }
// //
// //   AppBar _buildAppBar(double width, double height) {
// //     return AppBar(
// //       elevation: 2,
// //       backgroundColor: Colors.white,
// //       surfaceTintColor: AppColor.appBackgroundColor,
// //       shadowColor: Colors.grey.withOpacity(0.2),
// //       automaticallyImplyLeading: false,
// //       title: Column(
// //         crossAxisAlignment: CrossAxisAlignment.start,
// //         children: [
// //           MySofiaSansText(
// //             text: 'Hello Omaid'.toUpperCase(),
// //             fontSize: width * 0.05,
// //             height: height * 0.001,
// //           ),
// //           MyManropeText(
// //             text: 'Have a good day!',
// //             color: AppColor.greyTextColor,
// //             fontSize: width * 0.038,
// //           ),
// //         ],
// //       ),
// //       leadingWidth: width * 0.172,
// //       toolbarHeight: height * 0.09,
// //       leading: Padding(
// //         padding: EdgeInsets.only(left: width * 0.035),
// //         child: SvgPicture.asset(
// //           'assets/homePageIcons/profileicon.svg',
// //           fit: BoxFit.contain,
// //         ),
// //       ),
// //       actions: [
// //         IconButton(
// //           onPressed: () {},
// //           icon: SvgPicture.asset('assets/homePageIcons/notification.svg'),
// //         ),
// //         SizedBox(width: width * 0.015),
// //       ],
// //     );
// //   }
// //
// //   Widget _buildMotivationCard(double width, double height) {
// //     return Center(
// //       child: CustomContainer(
// //         color: AppColor.cardBackGroundBlueColor,
// //         child: Row(
// //           crossAxisAlignment: CrossAxisAlignment.start,
// //           mainAxisAlignment: MainAxisAlignment.spaceBetween,
// //           children: [
// //             SizedBox(
// //               width: width * 0.6,
// //               child: Padding(
// //                 padding: EdgeInsets.only(top: height * 0.04, left: width * 0.06),
// //                 child: Column(
// //                   crossAxisAlignment: CrossAxisAlignment.start,
// //                   children: [
// //                     Text(
// //                       "Today's Motivation",
// //                       style: GoogleFonts.damion(
// //                         fontSize: width * 0.055,
// //                         fontWeight: FontWeight.w500,
// //                         color: AppColor.primaryColor1,
// //                       ),
// //                     ),
// //                     SizedBox(height: height * 0.01),
// //                     MyManropeText(
// //                       text: 'Stay strong, because you are stronger than you think.',
// //                       color: AppColor.darkGreyColor,
// //                       fontSize: width * 0.04,
// //                       fontWeight: FontWeight.w600,
// //                     ),
// //                   ],
// //                 ),
// //               ),
// //             ),
// //             Image.asset(
// //               'assets/homePageIcons/withoutbg (1).png',
// //               height: height * 0.21,
// //               fit: BoxFit.fill,
// //             ),
// //           ],
// //         ),
// //       ),
// //     );
// //   }
// //
// //   Widget _buildDietSummaryCard(double width, double height) {
// //     return CustomContainer(
// //       child: Padding(
// //         padding: EdgeInsets.symmetric(horizontal: width * 0.03, vertical: height * 0.02),
// //         child: Column(
// //           crossAxisAlignment: CrossAxisAlignment.start,
// //           children: [
// //             _buildSectionHeader("Today's Diet Summary", "View Report", width),
// //             SizedBox(height: height * 0.01),
// //             MyManropeText(
// //               text: 'Overview of Your Meals and Nutrients Today',
// //               color: AppColor.greyTextColor,
// //               fontSize: AppSizer.fontSize13,
// //             ),
// //             SizedBox(height: height * 0.03),
// //             DietSummaryList(),
// //           ],
// //         ),
// //       ),
// //     );
// //   }
// //
// //   Widget _buildWaterMonitorCard(double width, double height) {
// //     return CustomContainer(
// //       color: AppColor.cardBackGroundBlueColor,
// //       child: Padding(
// //         padding: EdgeInsets.symmetric(horizontal: width * 0.03, vertical: height * 0.02),
// //         child: Column(
// //           crossAxisAlignment: CrossAxisAlignment.start,
// //           children: [
// //             _buildSectionHeader("Water Monitor", "View Report", width),
// //             SizedBox(height: height * 0.01),
// //             MyManropeText(
// //               text: 'Monitor your water intake throughout the day and reach your hydration goals.',
// //               color: AppColor.greyTextColor,
// //               fontSize: AppSizer.fontSize13,
// //             ),
// //             SizedBox(height: height * 0.03),
// //             Obx(() => Row(
// //               mainAxisAlignment: MainAxisAlignment.spaceBetween,
// //               children: List.generate(controller.waterAmounts.length, (index) {
// //                 return GestureDetector(
// //                   onTap: () => controller.updateSelectedIndex(index),
// //                   child: WaterIntakeCircle(
// //                     waterAmount: controller.waterAmounts[index],
// //                     isSelected: controller.selectedIndex.value == index,
// //                   ),
// //                 );
// //               }),
// //             )),
// //             SizedBox(height: height * 0.03),
// //             const LinearProgressExample(progressValue: 50),
// //             SizedBox(height: height * 0.03),
// //             _buildRecordWaterButton(width),
// //           ],
// //         ),
// //       ),
// //     );
// //   }
// //
// //   Widget _buildExerciseRoutineCard(double width, double height) {
// //     return        CustomContainer(
// //             child: Padding(
// //               padding: EdgeInsets.symmetric(
// //                   horizontal: width * 0.03, vertical: height * 0.02),
// //               child: Column(
// //                 crossAxisAlignment: CrossAxisAlignment.start,
// //                 children: [
// //                   MyManropeText(
// //                     text: "Your Exercise Routine",
// //                     fontWeight: FontWeight.w800,
// //                     fontSize: AppSizer.fontSize18,
// //                   ),
// //                   SizedBox(height: height * 0.01),
// //                   MyManropeText(
// //                     text: 'Explore all your assigned exercises',
// //                     color: AppColor.greyTextColor,
// //                     fontSize: AppSizer.fontSize13,
// //                   ),
// //                   SizedBox(height: height * 0.03),
// //                   Obx(() {
// //                     final workoutSessions = controller.workoutSessions;
// //                     final isExpanded = controller.isExpanded.value;
// //                     final remainingItemCount = workoutSessions.length - 4;
// //
// //                     // Determine the item count based on expanded/collapsed state
// //                     int calculateItemCount() {
// //                       return isExpanded
// //                           ? workoutSessions.length + 1
// //                           : (workoutSessions.length > 4
// //                               ? 5
// //                               : workoutSessions.length);
// //                     }
// //                     bool shouldShowViewMoreButton(int index) =>
// //                         !isExpanded && index == 4 && workoutSessions.length > 4;
// //
// //                     bool shouldShowShowLessButton(int index) =>
// //                         isExpanded && index == workoutSessions.length;
// //
// //                     return ListView.builder(
// //                       physics: const NeverScrollableScrollPhysics(),
// //                       shrinkWrap: true,
// //                       itemCount: calculateItemCount(),
// //                       itemBuilder: (context, index) {
// //                         // Display the "View More" button
// //                         if (shouldShowViewMoreButton(index)) {
// //                           return ActionListTile(
// //                             title: '+ $remainingItemCount More Activities',
// //                             onTap: () => controller.isExpanded.value = true,
// //                             iconSize: width * 0.035,
// //                           );
// //                         }
// //                         // Display the "Show Less" button
// //                         if (shouldShowShowLessButton(index)) {
// //                           return ActionListTile(
// //                             title: 'Show less',
// //                             onTap: () => controller.isExpanded.value = false,
// //                             iconSize: width * 0.035,
// //                           );
// //                         }
// //
// //                         // Display the workout session item
// //                         final session = workoutSessions[index];
// //                         return CustomListTile(
// //                           iconPath: session.iconPath,
// //                           title: session.title,
// //                           subtitle: '${session.time} • ${session.kcal}',
// //                           onTap: () {
// //                             // Define action on tap
// //                           },
// //                         );
// //                       },
// //                     );
// //                   }),
// //                 ],
// //               ),
// //             ),
// //           );
// //   }
// //
// //   Widget _buildCalmCornerCard(double width, double height) {
// //     return Center(
// //       child: CustomContainer(
// //         color: AppColor.cardBackGroundBlueColor,
// //         child: Row(
// //           crossAxisAlignment: CrossAxisAlignment.start,
// //           mainAxisAlignment: MainAxisAlignment.spaceBetween,
// //           children: [
// //             _buildCalmCornerDetails(width, height),
// //             Image.asset(
// //               'assets/homePageIcons/withoutbg (1).png',
// //               height: height * 0.21,
// //               fit: BoxFit.fill,
// //             ),
// //           ],
// //         ),
// //       ),
// //     );
// //   }
// //
// //   Widget _buildDiscoverMoreCard(double width, double height) {
// //     return CustomContainer(
// //       child: Padding(
// //         padding: EdgeInsets.symmetric(horizontal: width * 0.03, vertical: height * 0.02),
// //         child: Column(
// //           crossAxisAlignment: CrossAxisAlignment.start,
// //           children: [
// //             MyManropeText(
// //               text: "Discover More",
// //               fontWeight: FontWeight.w800,
// //               fontSize: AppSizer.fontSize18,
// //             ),
// //             SizedBox(height: height * 0.01),
// //             MyManropeText(
// //               text: 'Overview of Your Meals and Nutrients Today',
// //               color: AppColor.greyTextColor,
// //               fontSize: AppSizer.fontSize13,
// //             ),
// //             SizedBox(height: height * 0.03),
// //             _buildGridInfoCards(width, height),
// //           ],
// //         ),
// //       ),
// //     );
// //   }
// //
// //   Widget _buildSectionHeader(String title, String actionText, double width) {
// //     return Row(
// //       mainAxisAlignment: MainAxisAlignment.spaceBetween,
// //       children: [
// //         MyManropeText(
// //           text: title,
// //           fontWeight: FontWeight.w800,
// //           fontSize: AppSizer.fontSize18,
// //         ),
// //         MyManropeText(
// //           text: actionText,
// //           fontWeight: FontWeight.w800,
// //           fontSize: AppSizer.fontSize11,
// //           color: AppColor.primaryColor2,
// //         ),
// //       ],
// //     );
// //   }
// //
// //   Widget _buildRecordWaterButton(double width) {
// //     return Obx(
// //           () => Row(
// //         mainAxisAlignment: MainAxisAlignment.end,
// //         children: [
// //           CustomeButton(
// //             text: 'Record water'.toUpperCase(),
// //             colour: controller.selectedIndex.value == -1 ? AppColor.primaryColor4 : null,
// //             textColour: controller.selectedIndex.value == -1 ? AppColor.primaryColor1 : null,
// //             onPressed: () {},
// //             horizontalPadding: width * 0.05,
// //             transparent: controller.selectedIndex.value != -1,
// //             borderRadius: width * 0.012,
// //             borderWidth: width * 0.002,
// //           ),
// //         ],
// //       ),
// //     );
// //   }
// //
// //   Widget _buildGridInfoCards(double width, double height) {
// //     return GridView.builder(
// //       physics: const NeverScrollableScrollPhysics(),
// //       shrinkWrap: true,
// //       padding: EdgeInsets.all(width * 0.02),
// //       gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
// //         crossAxisCount: 2,
// //         crossAxisSpacing: width * 0.045,
// //         mainAxisSpacing: height * 0.02,
// //         childAspectRatio: width / (height * 0.445),
// //       ),
// //       itemCount: 4,
// //       itemBuilder: (context, index) {
// //         final cardData = controller.infoCardData[index];
// //         return InfoCard(
// //           iconPath: cardData['iconPath']!,
// //           title: cardData['title']!,
// //           description: cardData['description']!,
// //         );
// //       },
// //     );
// //   }
// //
// //   Widget _buildCalmCornerDetails(double width, double height) {
// //     return Padding(
// //       padding: EdgeInsets.symmetric(horizontal: width * 0.035, vertical: height * 0.02),
// //       child: SizedBox(
// //         width: width * 0.4,
// //         child: Column(
// //           crossAxisAlignment: CrossAxisAlignment.start,
// //           children: [
// //             MyManropeText(
// //               text: 'Calm Corner',
// //               fontWeight: FontWeight.w900,
// //               fontSize: AppSizer.fontSize16,
// //             ),
// //             SizedBox(height: height * 0.012),
// //             const MyManropeText(
// //               text: 'A 10-mins Sessions for today’s mood',
// //               fontWeight: FontWeight.w600,
// //               color: AppColor.greyTextColor,
// //             ),
// //             SizedBox(height: height * 0.012),
// //             const MyManropeText(
// //               text: '6 Sessions',
// //               color: AppColor.primaryColor2,
// //             ),
// //             SizedBox(height: height * 0.01),
// //             CustomeButton(
// //               text: "Start".toUpperCase(),
// //               onPressed: () {},
// //               icon: Icon(
// //                 Icons.play_circle,
// //                 color: Colors.white,
// //                 size: width * 0.04,
// //               ),
// //               horizontalPadding: width * 0.04,
// //               verticalPadding: height * 0.01,
// //               borderRadius: width * 0.015,
// //               textSize: width * 0.032,
// //             ),
// //           ],
// //         ),
// //       ),
// //     );
// //   }
// // }
//
// // class HomeView extends StatelessWidget {
// //   HomeView({super.key});
// //
// //   final HomeController controller = Get.put(HomeController());
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     final size = MediaQuery.sizeOf(context);
// //     final height = size.height;
// //     final width = size.width;
// //     return Scaffold(
// //       backgroundColor: AppColor.appBackgroundColor,
// //       appBar: AppBar(
// //         elevation: 2,
// //         backgroundColor: Colors.white,
// //         surfaceTintColor: AppColor.appBackgroundColor,
// //         shadowColor: Colors.grey.withOpacity(0.2),
// //         title: Column(
// //           crossAxisAlignment: CrossAxisAlignment.start,
// //           children: [
// //             MySofiaSansText(
// //               text: 'Hello Omaid'.toUpperCase(),
// //               fontSize: width * 0.05,
// //               height: height * 0.001,
// //             ),
// //             MyManropeText(
// //               text: 'Have a good day!',
// //               color: AppColor.greyTextColor,
// //               fontSize: width * 0.038,
// //             )
// //           ],
// //         ),
// //         automaticallyImplyLeading: false,
// //         leadingWidth: width * 0.172,
// //         toolbarHeight: height * 0.09,
// //         leading: Padding(
// //           padding: EdgeInsets.only(left: width * 0.035),
// //           child: SvgPicture.asset(
// //             'assets/homePageIcons/profileicon.svg',
// //             fit: BoxFit.contain,
// //           ),
// //         ),
// //         actions: [
// //           IconButton(
// //             onPressed: () {},
// //             icon: SvgPicture.asset('assets/homePageIcons/notification.svg'),
// //           ),
// //           SizedBox(width: width * 0.015),
// //         ],
// //       ),
// //       body: ListView(
// //         padding: EdgeInsets.symmetric(
// //             vertical: height * 0.015, horizontal: width * 0.04),
// //         children: [
// //           Center(
// //             child: CustomContainer(
// //               color: AppColor.cardBackGroundBlueColor,
// //               child: Row(
// //                 crossAxisAlignment: CrossAxisAlignment.start,
// //                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
// //                 children: [
// //                   SizedBox(
// //                     width: width * 0.6,
// //                     child: Stack(
// //                       children: [
// //                         Padding(
// //                           padding: EdgeInsets.only(
// //                               top: height * 0.04, left: width * 0.06),
// //                           child: Column(
// //                             crossAxisAlignment: CrossAxisAlignment.start,
// //                             children: [
// //                               Text(
// //                                 "Today's Motivation",
// //                                 style: GoogleFonts.damion(
// //                                   fontSize: width * 0.055,
// //                                   fontWeight: FontWeight.w500,
// //                                   fontStyle: FontStyle.normal,
// //                                   color: AppColor.primaryColor1,
// //                                 ),
// //                                 textAlign: TextAlign.start,
// //                                 overflow: TextOverflow.ellipsis,
// //                               ),
// //                               SizedBox(
// //                                 height: height * 0.01,
// //                               ),
// //                               MyManropeText(
// //                                 text:
// //                                     'Stay strong, because you are stronger than you think.',
// //                                 color: AppColor.darkGreyColor,
// //                                 fontSize: width * 0.04,
// //                                 fontWeight: FontWeight.w600,
// //                               )
// //                             ],
// //                           ),
// //                         ),
// //                         Padding(
// //                           padding: EdgeInsets.symmetric(
// //                               vertical: height * 0.03,
// //                               horizontal: width * 0.02),
// //                           child: SvgPicture.asset(
// //                               'assets/homePageIcons/tuneicon.svg'),
// //                         ),
// //                       ],
// //                     ),
// //                   ),
// //                   Image.asset(
// //                     'assets/homePageIcons/withoutbg (1).png',
// //                     height: height * 0.21,
// //                     fit: BoxFit.fill,
// //                   ),
// //                 ],
// //               ),
// //             ),
// //           ),
// //           SizedBox(height: height * 0.025),
// //           CustomContainer(
// //             // height: height * 0.3,
// //             child: Padding(
// //               padding: EdgeInsets.symmetric(
// //                   horizontal: width * 0.03, vertical: height * 0.02),
// //               child: Column(
// //                 crossAxisAlignment: CrossAxisAlignment.start,
// //                 children: [
// //                   Row(
// //                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
// //                     children: [
// //                       MyManropeText(
// //                         text: "Today's Diet Summary",
// //                         fontWeight: FontWeight.w800,
// //                         fontSize: AppSizer.fontSize18,
// //                       ),
// //                       MyManropeText(
// //                         text: "View Report",
// //                         fontWeight: FontWeight.w800,
// //                         fontSize: AppSizer.fontSize11,
// //                         color: AppColor.primaryColor2,
// //                       ),
// //                     ],
// //                   ),
// //                   SizedBox(height: height * 0.01),
// //                   MyManropeText(
// //                     text: 'Overview of Your Meals and Nutrients Today',
// //                     color: AppColor.greyTextColor,
// //                     fontSize: AppSizer.fontSize13,
// //                   ),
// //                   SizedBox(height: height * 0.03),
// //                   DietSummaryList(),
// //                 ],
// //               ),
// //             ),
// //           ),
// //           SizedBox(height: height * 0.02),
// //           CustomContainer(
// //             color: AppColor.cardBackGroundBlueColor,
// //             child: Padding(
// //               padding: EdgeInsets.symmetric(
// //                   horizontal: width * 0.03, vertical: height * 0.02),
// //               child: Column(
// //                 crossAxisAlignment: CrossAxisAlignment.start,
// //                 children: [
// //                   Row(
// //                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
// //                     children: [
// //                       MyManropeText(
// //                         text: "Water Monitor",
// //                         fontWeight: FontWeight.w800,
// //                         fontSize: AppSizer.fontSize18,
// //                       ),
// //                       MyManropeText(
// //                         text: "View Report",
// //                         fontWeight: FontWeight.w800,
// //                         fontSize: AppSizer.fontSize11,
// //                         color: AppColor.primaryColor2,
// //                       ),
// //                     ],
// //                   ),
// //                   SizedBox(height: height * 0.01),
// //                   MyManropeText(
// //                     text:
// //                         'Monitor your water intake throughout the day and reach your hydration goals.',
// //                     color: AppColor.greyTextColor,
// //                     fontSize: AppSizer.fontSize13,
// //                   ),
// //                   SizedBox(height: height * 0.03),
// //                   Obx(() => Row(
// //                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
// //                         children: List.generate(controller.waterAmounts.length,
// //                             (index) {
// //                           return GestureDetector(
// //                             onTap: () {
// //                               controller.updateSelectedIndex(index);
// //                             },
// //                             child: WaterIntakeCircle(
// //                               waterAmount: controller.waterAmounts[index],
// //                               isSelected:
// //                                   controller.selectedIndex.value == index,
// //                             ),
// //                           );
// //                         }),
// //                       )),
// //                   SizedBox(height: height * 0.03),
// //                   const LinearProgressExample(
// //                     progressValue: 50,
// //                   ),
// //                   SizedBox(height: height * 0.03),
// //                   Obx(
// //                     () => Row(
// //                       mainAxisAlignment: MainAxisAlignment.end,
// //                       children: [
// //                         controller.selectedIndex.value == -1
// //                             ? CustomeButton(
// //                                 text: 'Record water'.toUpperCase(),
// //                                 colour: AppColor.primaryColor4,
// //                                 textColour: AppColor.primaryColor1,
// //                                 onPressed: () {},
// //                                 horizontalPadding: width * 0.05,
// //                                 transparent: false,
// //                                 borderRadius: width * 0.012,
// //                                 borderWidth: width * 0.002,
// //                               )
// //                             : CustomeButton(
// //                                 text: 'Record water'.toUpperCase(),
// //                                 onPressed: () {},
// //                                 horizontalPadding: width * 0.05,
// //                                 borderRadius: width * 0.012,
// //                                 borderWidth: width * 0.002,
// //                               ),
// //                       ],
// //                     ),
// //                   )
// //                 ],
// //               ),
// //             ),
// //           ),
// //           SizedBox(height: height * 0.02),
// //           CustomContainer(
// //             child: Padding(
// //               padding: EdgeInsets.symmetric(
// //                   horizontal: width * 0.03, vertical: height * 0.02),
// //               child: Column(
// //                 crossAxisAlignment: CrossAxisAlignment.start,
// //                 children: [
// //                   MyManropeText(
// //                     text: "Your Exercise Routine",
// //                     fontWeight: FontWeight.w800,
// //                     fontSize: AppSizer.fontSize18,
// //                   ),
// //                   SizedBox(height: height * 0.01),
// //                   MyManropeText(
// //                     text: 'Explore all your assigned exercises',
// //                     color: AppColor.greyTextColor,
// //                     fontSize: AppSizer.fontSize13,
// //                   ),
// //                   SizedBox(height: height * 0.03),
// //                   Obx(() {
// //                     final workoutSessions = controller.workoutSessions;
// //                     final isExpanded = controller.isExpanded.value;
// //                     final remainingItemCount = workoutSessions.length - 4;
// //
// //                     // Determine the item count based on expanded/collapsed state
// //                     int calculateItemCount() {
// //                       return isExpanded
// //                           ? workoutSessions.length + 1
// //                           : (workoutSessions.length > 4
// //                               ? 5
// //                               : workoutSessions.length);
// //                     }
// //                     bool shouldShowViewMoreButton(int index) =>
// //                         !isExpanded && index == 4 && workoutSessions.length > 4;
// //
// //                     bool shouldShowShowLessButton(int index) =>
// //                         isExpanded && index == workoutSessions.length;
// //
// //                     return ListView.builder(
// //                       physics: const NeverScrollableScrollPhysics(),
// //                       shrinkWrap: true,
// //                       itemCount: calculateItemCount(),
// //                       itemBuilder: (context, index) {
// //                         // Display the "View More" button
// //                         if (shouldShowViewMoreButton(index)) {
// //                           return ActionListTile(
// //                             title: '+ $remainingItemCount More Activities',
// //                             onTap: () => controller.isExpanded.value = true,
// //                             iconSize: width * 0.035,
// //                           );
// //                         }
// //                         // Display the "Show Less" button
// //                         if (shouldShowShowLessButton(index)) {
// //                           return ActionListTile(
// //                             title: 'Show less',
// //                             onTap: () => controller.isExpanded.value = false,
// //                             iconSize: width * 0.035,
// //                           );
// //                         }
// //
// //                         // Display the workout session item
// //                         final session = workoutSessions[index];
// //                         return CustomListTile(
// //                           iconPath: session.iconPath,
// //                           title: session.title,
// //                           subtitle: '${session.time} • ${session.kcal}',
// //                           onTap: () {
// //                             // Define action on tap
// //                           },
// //                         );
// //                       },
// //                     );
// //                   }),
// //                 ],
// //               ),
// //             ),
// //           ),
// //           SizedBox(height: height * 0.02),
// //           Center(
// //             child: CustomContainer(
// //               color: AppColor.cardBackGroundBlueColor,
// //               child: Row(
// //                 crossAxisAlignment: CrossAxisAlignment.start,
// //                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
// //                 children: [
// //                   Padding(
// //                     padding: EdgeInsets.symmetric(
// //                         horizontal: width * 0.035, vertical: height * 0.02),
// //                     child: SizedBox(
// //                       width: width * 0.4,
// //                       child: Column(
// //                         crossAxisAlignment: CrossAxisAlignment.start,
// //                         children: [
// //                           MyManropeText(
// //                             text: 'Calm Corner',
// //                             fontWeight: FontWeight.w900,
// //                             fontSize: AppSizer.fontSize16,
// //                           ),
// //                           SizedBox(
// //                             height: height * 0.012,
// //                           ),
// //                           const MyManropeText(
// //                             text: 'A 10-mins Sessions for today’s mood',
// //                             fontWeight: FontWeight.w600,
// //                             color: AppColor.greyTextColor,
// //                           ),
// //                           SizedBox(
// //                             height: height * 0.012,
// //                           ),
// //                           const MyManropeText(
// //                             text: '6 Sessions',
// //                             color: AppColor.primaryColor2,
// //                           ),
// //                           SizedBox(
// //                             height: height * 0.01,
// //                           ),
// //                           SizedBox(
// //                             height: height * 0.045,
// //                             child: CustomeButton(
// //                               text: "Start".toUpperCase(),
// //                               onPressed: () {},
// //                               icon: Icon(
// //                                 Icons.play_circle,
// //                                 color: Colors.white,
// //                                 size: width * 0.04,
// //                               ),
// //                               horizontalPadding: width * 0.04,
// //                               verticalPadding: height * 0.01,
// //                               borderRadius: width * 0.015,
// //                               textSize: width * 0.032,
// //                             ),
// //                           )
// //                         ],
// //                       ),
// //                     ),
// //                   ),
// //                   Image.asset(
// //                     'assets/homePageIcons/withoutbg (1).png',
// //                     height: height * 0.21,
// //                     fit: BoxFit.fill,
// //                   ),
// //                 ],
// //               ),
// //             ),
// //           ),
// //           SizedBox(height: height * 0.02),
// //           CustomContainer(
// //             child: Padding(
// //               padding: EdgeInsets.symmetric(
// //                   horizontal: width * 0.03, vertical: height * 0.02),
// //               child: Column(
// //                 crossAxisAlignment: CrossAxisAlignment.start,
// //                 children: [
// //                   MyManropeText(
// //                     text: "Discover More",
// //                     fontWeight: FontWeight.w800,
// //                     fontSize: AppSizer.fontSize18,
// //                   ),
// //                   SizedBox(height: height * 0.01),
// //                   MyManropeText(
// //                     text: 'Overview of Your Meals and Nutrients Today',
// //                     color: AppColor.greyTextColor,
// //                     fontSize: AppSizer.fontSize13,
// //                   ),
// //                   SizedBox(height: height * 0.03),
// //                   GridView.builder(
// //                     physics: const NeverScrollableScrollPhysics(),
// //                     shrinkWrap: true,
// //                     padding: EdgeInsets.all(width * 0.02),
// //                     gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
// //                       crossAxisCount: 2,
// //                       crossAxisSpacing: width * 0.045,
// //                       mainAxisSpacing: height * 0.02,
// //                       childAspectRatio:
// //                           width / (height * 0.445), // Adjusts item aspect ratio
// //                     ),
// //
// //                     itemCount: 4,
// //                     // Display this container 4 times
// //                     itemBuilder: (context, index) {
// //                       final cardData = controller.infoCardData[index];
// //
// //                       return InfoCard(
// //                         iconPath: cardData['iconPath']!,
// //                         title: cardData['title']!,
// //                         description: cardData['description']!,
// //                       );
// //                     },
// //                   )
// //                 ],
// //               ),
// //             ),
// //           ),
// //           SizedBox(
// //             height: height * 0.05,
// //           )
// //         ],
// //       ),
// //     );
// //   }
// // }
//
// // Container(
// //   width: width * 0.42,
// //   height: height * 0.18,
// //   decoration: BoxDecoration(
// //       borderRadius: BorderRadius.circular(width * 0.025),
// //       border: Border.all(
// //           width: 1.5, color: AppColor.primaryColor4)),
// //   child: Column(
// //     crossAxisAlignment: CrossAxisAlignment.center,
// //     mainAxisAlignment: MainAxisAlignment.center,
// //     children: [
// //       CircularIconContainer(
// //         iconPath:
// //             'assets/homePageIcons/nutritioninsights.svg',
// //         backgroundColor: AppColor.primaryColor4,
// //       ),
// //       SizedBox(height: height*0.01,),
// //       MySofiaSansText(
// //         text: 'Nutrition Insights',
// //         fontSize: width * 0.04,
// //         fontWeight: FontWeight.w900,
// //       ),
// //       SizedBox(height: height*0.001,),
// //
// //       MyManropeText(
// //         text: 'Tips and insights for a balanced diet.',
// //         fontWeight: FontWeight.w600,
// //         color: AppColor.greyTextColor,
// //       )
// //     ],
// //   ),
// // ),
//
// // SizedBox(
// //   height: height * 0.02,
// // ),
// // Center(
// //   child: CustomContainer(
// //     color: AppColor.cardBackGroundBlueColor,
// //     child: Row(
// //       mainAxisAlignment: MainAxisAlignment.spaceBetween,
// //       children: [
// //         SizedBox(
// //           width: width * 0.6,
// //           child: Column(
// //             crossAxisAlignment: CrossAxisAlignment.start,
// //             children: [
// //               Text(
// //                 "Today's Motivation",
// //                 style: GoogleFonts.damion(
// //                   fontSize: width * 0.055,
// //                   fontWeight: FontWeight.w500,
// //                   color: AppColor.primaryColor1,
// //                 ),
// //                 overflow: TextOverflow.ellipsis,
// //               ),
// //               SizedBox(height: height * 0.01),
// //               MyManropeText(
// //                 text: 'Stay strong, because you are stronger than you think.',
// //                 color: AppColor.darkGreyColor,
// //                 fontSize: width * 0.04,
// //                 fontWeight: FontWeight.w600,
// //               ),
// //             ],
// //           ),
// //         ),
// //         SvgPicture.asset(
// //           'assets/homePageIcons/banner1.svg',
// //           height: height * 0.21,
// //           fit: BoxFit.fill,
// //         ),
// //       ],
// //     ),
// //   ),
// // ),
//
// // CustomListTile(
// //   iconPath: "assets/tempicons/Group.svg",
// //   title: 'Strength & Conditioning',
// //   subtitle: '30 mins  •  182 kcal',
// //   onTap: () {
// //     print("PPP");
// //     // Define action on tap
// //   },
// // ),
//
// // ListTile(
// //   onTap: (){},
// //   contentPadding: EdgeInsets.zero,
// //   leading: Container(
// //     width: width * 0.12, // Diameter of the circle
// //     height: width * 0.12, // Diameter of the circle
// //     decoration: BoxDecoration(
// //       color: Colors.white,
// //       shape: BoxShape.circle,
// //       border: Border.all(
// //         color: AppColor.primaryColor1,
// //         width: 1.3,
// //       ),
// //     ),
// //     child: Padding(
// //       padding: EdgeInsets.all(width * 0.02),
// //       // Optional padding for spacing
// //       child: SvgPicture.asset(
// //         "assets/tempicons/Group.svg",
// //         height: height * 0.02,
// //         fit: BoxFit
// //             .contain, // Ensure SVG fits proportionally within the container
// //       ),
// //     ),
// //   ),
// //   title: MySofiaSansText(
// //     text: 'Strength & Conditioning',
// //     color: AppColor.primaryColor2,
// //     fontSize: AppSizer.fontSize15,
// //     fontWeight: FontWeight.w800,
// //   ),
// //   subtitle: MyManropeText(
// //     text: '30 mins  •  182 kcal',
// //     color: AppColor.greyTextColor,
// //     fontSize: AppSizer.fontSize11,
// //   ),
// //   trailing: Icon(Icons.arrow_forward_ios,size: width*0.035,),
// // )
// // class HomeView extends StatelessWidget {
// //   HomeView({super.key});
// //
// //   HomeController controller = Get.put(HomeController());
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     final size = MediaQuery.sizeOf(context);
// //     final height = size.height;
// //     final width = size.width;
// //     return Scaffold(
// //         backgroundColor: AppColor.appBackgroundColor,
// //         appBar: AppBar(
// //           elevation: 5,
// //           backgroundColor: Colors.white,
// //           surfaceTintColor: AppColor.appBackgroundColor,
// //           shadowColor: Colors.grey.withOpacity(0.5),
// //           title: Column(
// //             crossAxisAlignment: CrossAxisAlignment.start,
// //             children: [
// //               MySofiaSansText(
// //                 text: 'Hello Omaid'.toUpperCase(),
// //                 fontSize: width * 0.05,
// //                 height: height * 0.001,
// //               ),
// //               MyManropeText(
// //                 text: 'Have a good day!',
// //                 color: AppColor.greyTextColor,
// //                 fontSize: width * 0.038,
// //               )
// //             ],
// //           ),
// //           // centerTitle: true,
// //           automaticallyImplyLeading: false,
// //           leadingWidth: width * 0.172,
// //
// //           toolbarHeight: height * 0.09,
// //           leading: Padding(
// //             padding: EdgeInsets.only(left: width * 0.035),
// //             child: SvgPicture.asset(
// //               'assets/homePageIcons/profileicon.svg',
// //               fit: BoxFit.contain,
// //             ),
// //           ),
// //           actions: [
// //             IconButton(
// //                 onPressed: () {},
// //                 icon:
// //                     SvgPicture.asset('assets/homePageIcons/notification.svg')),
// //             SizedBox(
// //               width: width * 0.015,
// //             )
// //           ],
// //         ),
// //         body: SingleChildScrollView(
// //           child: Column(
// //             crossAxisAlignment: CrossAxisAlignment.center,
// //             children: [
// //               SizedBox(
// //                 height: height * 0.02,
// //               ),
// //               Center(
// //                 child: CustomContainer(
// //                   color: AppColor.cardBackGroundBlueColor,
// //                   child: Row(
// //                     crossAxisAlignment: CrossAxisAlignment.start,
// //                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
// //                     children: [
// //                       SizedBox(
// //                         width: width * 0.6,
// //                         child: Stack(
// //                           children: [
// //                             Padding(
// //                               padding: EdgeInsets.only(
// //                                   top: height * 0.04, left: width * 0.06),
// //                               child: Column(
// //                                 crossAxisAlignment: CrossAxisAlignment.start,
// //                                 children: [
// //                                   Text(
// //                                     "Today's Motivation",
// //                                     style: GoogleFonts.damion(
// //                                       fontSize: width * 0.055,
// //                                       fontWeight: FontWeight.w500,
// //                                       fontStyle: FontStyle.normal,
// //                                       color: AppColor.primaryColor1,
// //                                     ),
// //                                     textAlign: TextAlign.start,
// //                                     overflow: TextOverflow.ellipsis,
// //                                   ),
// //                                   SizedBox(
// //                                     height: height * 0.01,
// //                                   ),
// //                                   MyManropeText(
// //                                     text:
// //                                         'Stay strong, because you are stronger than you think.',
// //                                     color: AppColor.darkGreyColor,
// //                                     fontSize: width * 0.04,
// //                                     fontWeight: FontWeight.w600,
// //                                   )
// //                                 ],
// //                               ),
// //                             ),
// //                             Padding(
// //                               padding: EdgeInsets.symmetric(
// //                                   vertical: height * 0.03,
// //                                   horizontal: width * 0.02),
// //                               child: SvgPicture.asset(
// //                                   'assets/homePageIcons/tuneicon.svg'),
// //                             ),
// //                           ],
// //                         ),
// //                       ),
// //                       SvgPicture.asset(
// //                         'assets/homePageIcons/banner1.svg',
// //                         height: height * 0.21,
// //                         fit: BoxFit.fill,
// //                       ),
// //                     ],
// //                   ),
// //                 ),
// //               ),
// //               SizedBox(
// //                 height: height * 0.02,
// //               ),
// //               CustomContainer(
// //                   height: height * 0.3,
// //                   child: Padding(
// //                     padding: EdgeInsets.symmetric(
// //                         horizontal: width * 0.03, vertical: height * 0.01),
// //                     child: Column(
// //                       crossAxisAlignment: CrossAxisAlignment.start,
// //                       children: [
// //                         Row(
// //                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
// //                           children: [
// //                             MyManropeText(
// //                               text: "Today's Diet Summary",
// //                               fontWeight: FontWeight.w800,
// //                               fontSize: AppSizer.fontSize18,
// //                             ),
// //                             MyManropeText(
// //                               text: "View Report",
// //                               fontWeight: FontWeight.w800,
// //                               fontSize: AppSizer.fontSize11,
// //                               color: AppColor.primaryColor2,
// //                             ),
// //                           ],
// //                         ),
// //                         SizedBox(
// //                           height: height * 0.01,
// //                         ),
// //                         MyManropeText(
// //                           text: 'Overview of Your Meals and Nutrients Today',
// //                           color: AppColor.greyTextColor,
// //                           fontSize: AppSizer.fontSize13,
// //                         ),
// //                         SizedBox(
// //                           height: height * 0.035,
// //                         ),
// //                         DietSummaryList()
// //                       ],
// //                     ),
// //                   )),
// //               SizedBox(
// //                 height: height * 0.02,
// //               ),
// //               CustomContainer(
// //                   height: height * 0.4,
// //                   color: AppColor.cardBackGroundBlueColor,
// //                   child: Padding(
// //                     padding: EdgeInsets.symmetric(
// //                         horizontal: width * 0.03, vertical: height * 0.01),
// //                     child: Column(
// //                       crossAxisAlignment: CrossAxisAlignment.start,
// //                       children: [
// //                         Row(
// //                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
// //                           children: [
// //                             MyManropeText(
// //                               text: "Water Monitor",
// //                               fontWeight: FontWeight.w800,
// //                               fontSize: AppSizer.fontSize18,
// //                             ),
// //                             MyManropeText(
// //                               text: "View Report",
// //                               fontWeight: FontWeight.w800,
// //                               fontSize: AppSizer.fontSize11,
// //                               color: AppColor.primaryColor2,
// //                             ),
// //                           ],
// //                         ),
// //                         SizedBox(
// //                           height: height * 0.01,
// //                         ),
// //                         MyManropeText(
// //                           text:
// //                               'Monitor your water intake throughout the day and reach your hydration goals.',
// //                           color: AppColor.greyTextColor,
// //                           fontSize: AppSizer.fontSize13,
// //                         ),
// //                         SizedBox(
// //                           height: height * 0.035,
// //                         ),
// //                         Row(
// //                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
// //                           children: List.generate(
// //                               controller.waterAmounts.length, (index) {
// //                             return GestureDetector(
// //                               onTap: () {
// //                                 controller.updateSelectedIndex(
// //                                     index); // Update the selected index in the controller
// //                               },
// //                               child: Obx(() => WaterIntakeCircle(
// //                                     waterAmount: controller.waterAmounts[index],
// //                                     isSelected:
// //                                         controller.selectedIndex.value == index,
// //                                   )),
// //                             );
// //                           }),
// //                         ),
// //                         SizedBox(
// //                           height: height * 0.03,
// //                         ),
// //                         LinearProgressExample(
// //                           progressValue: 50,
// //                         ),
// //                         SizedBox(
// //                           height: height * 0.025,
// //                         ),
// //                         Row(
// //                           mainAxisAlignment: MainAxisAlignment.end,
// //                           children: [
// //                             CustomeButton(text: 'Record water'.toUpperCase(), onPressed: (){},
// //                             horizontalPadding: width*0.05,
// //                               transparent: true,
// //                             ),
// //                           ],
// //                         )
// //                       ],
// //                     ),
// //                   )),
// //             ],
// //           ),
// //         ));
// //   }
// // }
//
// // class LinearProgressExample extends StatelessWidget {
// //   final double progressValue; // Value between 0.0 and 1.0
// //
// //   const LinearProgressExample({Key? key, required this.progressValue})
// //       : super(key: key);
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     return Column(
// //       mainAxisAlignment: MainAxisAlignment.center,
// //       children: [
// //         Row(
// //           mainAxisAlignment: MainAxisAlignment.spaceBetween,
// //           children: [
// //             MyManropeText(
// //               text: '${progressValue.toInt()}% Completed',
// //               color: AppColor.greyTextColor,
// //             ),
// //             MyManropeText(
// //               text: 'Goal: 2.5 L',
// //               color: AppColor.greyTextColor,
// //             ),
// //           ],
// //         ),
// //         SizedBox(height: AppSizer.height * 0.01),
// //         ClipRRect(
// //           borderRadius: BorderRadius.circular(25), // Set border radius here
// //           child: LinearProgressIndicator(
// //             value: progressValue / 100,
// //             minHeight: 10,
// //             backgroundColor: AppColor.primaryColor4,
// //             // Background color of the bar
// //             color: AppColor.primaryColor2,
// //             // Color of the progress bar
// //
// //             borderRadius: BorderRadius.circular(25),
// //           ),
// //         ),
// //       ],
// //     );
// //   }
// // }
//
// // Container(
// //   width: width * 0.12, // Diameter of the circle
// //   height: width * 0.12, // Diameter of the circle
// //   decoration: BoxDecoration(
// //     color: AppColor.cardBackGroundBlueColor,
// //     // Background color
// //     shape: BoxShape.circle,
// //     border: Border.all(
// //       color: AppColor.primaryColor1, // Border color
// //       width: 1.5, // Border width
// //     ),
// //   ),
// //   child: Column(
// //     crossAxisAlignment: CrossAxisAlignment.center,
// //     mainAxisAlignment: MainAxisAlignment.center,
// //     children: [
// //       // SvgPicture.asset('assets/homePageIcons/waterdrop.svg',),
// //       SvgPicture.asset(
// //         'assets/homePageIcons/fillWaterDrop.svg',
// //       ),
// //       MyManropeText(
// //         text: '100 ml',
// //         fontSize: width * 0.02,
// //       ),
// //     ],
// //   ),
// // )
//
// // Container(
// //   width: width * 0.72,
// //   height: height * 0.13,
// //   decoration: BoxDecoration(
// //     borderRadius: BorderRadius.circular(width * 0.025),
// //     border: Border(
// //       left: BorderSide(
// //         color: AppColor.cardGreen,
// //         width: width * 0.01, // Thicker left border
// //       ),
// //       top: BorderSide(
// //         color: AppColor.cardGreen,
// //         // Color for the top border
// //         width: width * 0.002, // Thinner top border
// //       ),
// //       right: BorderSide(
// //         color: AppColor.cardGreen,
// //         // Color for the right border
// //         width: width * 0.002, // Thinner top border
// //       ),
// //       bottom: BorderSide(
// //         color: AppColor.cardGreen,
// //         // Color for the bottom border
// //         width: width * 0.002, // Thinner top border
// //       ),
// //     ),
// //   ),
// //   child: Row(
// //     mainAxisAlignment: MainAxisAlignment.spaceAround,
// //     // crossAxisAlignment: CrossAxisAlignment.center,
// //     children: [
// //       Padding(
// //         padding: EdgeInsets.symmetric(
// //             vertical: AppSizer.vertical5,
// //             horizontal: AppSizer.horizontal1),
// //         child: Column(
// //           crossAxisAlignment: CrossAxisAlignment.start,
// //           mainAxisAlignment: MainAxisAlignment.spaceEvenly,
// //           children: [
// //             MyManropeText(
// //               text: "Calories:",
// //               color: AppColor.greyTextColor,
// //               fontSize: AppSizer.fontSize14,
// //             ),
// //             MySofiaSansText(
// //               text: "250 kcal",
// //               color: AppColor.primaryColor1,
// //               fontWeight: FontWeight.w800,
// //               fontSize: AppSizer.fontSize28,
// //             ),
// //             MyManropeText(
// //               text: "Goals: 2000 kcal",
// //               color: AppColor.primaryColor2,
// //               fontWeight: FontWeight.w600,
// //               fontSize: AppSizer.fontSize11,
// //
// //             )
// //           ],
// //         ),
// //       ),
// //
// //       Container(
// //         width: width * 0.26,
// //         margin: EdgeInsets.only(top: height*0.027),
// //         child: CircularProgressGauge(
// //           progress: 0.50, // 86% progress
// //           backgroundColor: AppColor.greyTextColor,
// //           progressColor: AppColor.cardGreen,
// //           shadowColor: AppColor.cardGreen,
// //         ),
// //       ),
// //
// //
// //
// //       // SemiCircleProgressIndicator(
// //       //   progress: 0.86, // 86% progress
// //       //   width: 100,
// //       //   height: 100,
// //       //   backgroundColor:AppColor.greyTextColor,
// //       //   progressColor: AppColor.cardGreen,
// //       // ),
// //
// //       // SemiCircleProgressIndicator(progress: 0.05,height: height,width: width,backgroundColor: Colors.green,progressColor: Colors.red,)
// //       // Container(
// //       //   color: Colors.red,
// //       //   width: width * 0.25,
// //       //   height: width * 0.2,
// //       //   child: Stack(
// //       //     alignment: Alignment.center,
// //       //     children: [
// //       //       SizedBox(
// //       //         width: width * 0.18,
// //       //         height: width * 0.18,
// //       //         child: CircularProgressIndicator(
// //       //           value: 0.08,
// //       //           strokeWidth: 2,
// //       //           color: AppColor.cardGreen,
// //       //
// //       //           backgroundColor: AppColor.greyTextColor.withOpacity(0.2),
// //       //           valueColor:
// //       //               AlwaysStoppedAnimation<Color>(Colors.green),
// //       //         ),
// //       //       ),
// //       //       // Column(
// //       //       //   mainAxisAlignment: MainAxisAlignment.center,
// //       //       //   children: [
// //       //       //     MySofiaSansText(
// //       //       //       text: "250 kcal",
// //       //       //       color: AppColor.primaryColor1,
// //       //       //       fontWeight: FontWeight.w800,
// //       //       //       fontSize: AppSizer.fontSize24,
// //       //       //       height: width * 0.0025,
// //       //       //     ),
// //       //       //     MyManropeText(
// //       //       //       text: "Consumed",
// //       //       //       color: AppColor.greyTextColor,
// //       //       //       fontWeight: FontWeight.w600,
// //       //       //       fontSize: AppSizer.fontSize8,
// //       //       //     ),
// //       //       //   ],
// //       //       // ),
// //       //     ],
// //       //   ),
// //       // ),
// //     ],
// //   ),
// // ),
// // SizedBox(
// //   height: height * 0.13,
// //   child: ListView(
// //     scrollDirection: Axis.horizontal,
// //     children: [
// //       DietSummaryContainer(
// //         title: "Calories:",
// //         mainContent: "250 kcal",
// //         subtitle: "2000 kcal",
// //         progress: 0.86,
// //         // 86% progress
// //         borderColor: AppColor.cardGreen,
// //         progressColor: AppColor.cardGreen,
// //         shadowColor: Colors.greenAccent,
// //       ),
// //       DietSummaryContainer(
// //         title: "Protein:",
// //         mainContent: "50 g",
// //         subtitle: "100 g",
// //         progress: 0.5,
// //         // 50% progress
// //         borderColor: AppColor.cardOrange,
// //         progressColor: AppColor.cardOrange,
// //         shadowColor: AppColor.cardOrange,
// //       ),
// //     ],
// //   ),
// // )
// // class CustomCircularProgressIndicator extends StatelessWidget {
// //   final double progress;
// //   final double width;
// //   final double height;
// //   final Color backgroundColor;
// //   final Color progressColor;
// //   final Color shadowColor;
// //
// //   const CustomCircularProgressIndicator({
// //     Key? key,
// //     required this.progress,
// //     required this.width,
// //     required this.height,
// //     this.backgroundColor = Colors.grey,
// //     this.progressColor = Colors.green,
// //     this.shadowColor = Colors.greenAccent,
// //   }) : super(key: key);
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     return SizedBox(
// //       width: width,
// //       height: height,
// //       child: CustomPaint(
// //         painter: _ArcProgressPainter(
// //           progress: progress,
// //           backgroundColor: backgroundColor,
// //           progressColor: progressColor,
// //           shadowColor: shadowColor,
// //         ),
// //         child: Center(
// //           child: Column(
// //             mainAxisAlignment: MainAxisAlignment.center,
// //             children: [
// //               Text(
// //                 "${(progress * 100).toInt()}%",
// //                 style: TextStyle(
// //                   fontSize: width * 0.15,
// //                   fontWeight: FontWeight.bold,
// //                   color: Colors.black,
// //                 ),
// //               ),
// //               Text(
// //                 "Consumed",
// //                 style: TextStyle(
// //                   fontSize: width * 0.07,
// //                   color: Colors.grey,
// //                 ),
// //               ),
// //             ],
// //           ),
// //         ),
// //       ),
// //     );
// //   }
// // }
// //
// // class _ArcProgressPainter extends CustomPainter {
// //   final double progress;
// //   final Color backgroundColor;
// //   final Color progressColor;
// //   final Color shadowColor;
// //
// //   _ArcProgressPainter({
// //     required this.progress,
// //     required this.backgroundColor,
// //     required this.progressColor,
// //     required this.shadowColor,
// //   });
// //
// //   @override
// //   void paint(Canvas canvas, Size size) {
// //     final double strokeWidth = 8.0;
// //
// //     final Paint backgroundPaint = Paint()
// //       ..color = backgroundColor
// //       ..style = PaintingStyle.stroke
// //       ..strokeWidth = strokeWidth
// //       ..strokeCap = StrokeCap.round;
// //
// //     final Paint shadowPaint = Paint()
// //       ..color = shadowColor.withOpacity(0.3)
// //       ..style = PaintingStyle.stroke
// //       ..strokeWidth = strokeWidth + 6.0
// //       ..strokeCap = StrokeCap.round
// //       ..maskFilter = MaskFilter.blur(BlurStyle.normal, 10);
// //
// //     final Paint progressPaint = Paint()
// //       ..color = progressColor
// //       ..style = PaintingStyle.stroke
// //       ..strokeWidth = strokeWidth
// //       ..strokeCap = StrokeCap.round;
// //
// //     final Rect rect = Rect.fromCircle(
// //       center: Offset(size.width / 2, size.height / 2),
// //       radius: size.width / 2 - strokeWidth,
// //     );
// //
// //     final double startAngle = 5 * pi / 4; // 225 degrees
// //     final double sweepAngle = 3 * pi / 2 * progress; // 75% of the circle
// //
// //     // Draw the background arc (full 75% arc)
// //     canvas.drawArc(rect, startAngle, 3 * pi / 2, false, backgroundPaint);
// //
// //     // Draw the shadow arc behind the progress arc for a glowing effect
// //     canvas.drawArc(rect, startAngle, sweepAngle, false, shadowPaint);
// //
// //     // Draw the actual progress arc
// //     canvas.drawArc(rect, startAngle, sweepAngle, false, progressPaint);
// //   }
// //
// //   @override
// //   bool shouldRepaint(covariant CustomPainter oldDelegate) {
// //     return true;
// //   }
// // }
// //
// // class CalorieProgressCard extends StatelessWidget {
// //   final double width;
// //   final double height;
// //   final int currentCalories;
// //   final int goalCalories;
// //   final double progress; // percentage as a decimal (e.g., 0.86 for 86%)
// //
// //   const CalorieProgressCard({
// //     Key? key,
// //     required this.width,
// //     required this.height,
// //     required this.currentCalories,
// //     required this.goalCalories,
// //     required this.progress,
// //   }) : super(key: key);
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     return Container(
// //       width: width * 0.65,
// //       height: height * 0.15,
// //       padding: EdgeInsets.all(width * 0.03),
// //       decoration: BoxDecoration(
// //         borderRadius: BorderRadius.circular(width * 0.025),
// //         border: Border(
// //           left: BorderSide(
// //             color: Colors.green,
// //             width: width * 0.015,
// //           ),
// //           top: BorderSide(
// //             color: Colors.green,
// //             width: width * 0.002,
// //           ),
// //           right: BorderSide(
// //             color: Colors.green,
// //             width: width * 0.002,
// //           ),
// //           bottom: BorderSide(
// //             color: Colors.green,
// //             width: width * 0.002,
// //           ),
// //         ),
// //       ),
// //       child: Row(
// //         children: [
// //           // Left side: Calorie information
// //           Expanded(
// //             child: Column(
// //               crossAxisAlignment: CrossAxisAlignment.start,
// //               mainAxisAlignment: MainAxisAlignment.center,
// //               children: [
// //                 Text(
// //                   "Calories:",
// //                   style: TextStyle(
// //                     color: Colors.grey,
// //                     fontSize: width * 0.04,
// //                     fontWeight: FontWeight.w600,
// //                   ),
// //                 ),
// //                 Text(
// //                   "$currentCalories kcal",
// //                   style: TextStyle(
// //                     color: Colors.black,
// //                     fontSize: width * 0.06,
// //                     fontWeight: FontWeight.bold,
// //                   ),
// //                 ),
// //                 Text(
// //                   "Goals: $goalCalories kcal",
// //                   style: TextStyle(
// //                     color: Colors.blueAccent,
// //                     fontSize: width * 0.035,
// //                     fontWeight: FontWeight.w500,
// //                   ),
// //                 ),
// //               ],
// //             ),
// //           ),
// //           // Right side: Circular progress indicator
// //           SizedBox(
// //             width: width * 0.25,
// //             height: width * 0.25,
// //             child: Stack(
// //               alignment: Alignment.center,
// //               children: [
// //                 CircularProgressIndicator(
// //                   value: progress,
// //                   strokeWidth: 6,
// //                   backgroundColor: Colors.grey.withOpacity(0.2),
// //                   valueColor: AlwaysStoppedAnimation<Color>(Colors.green),
// //                 ),
// //                 Column(
// //                   mainAxisAlignment: MainAxisAlignment.center,
// //                   children: [
// //                     Text(
// //                       "${(progress * 100).toInt()}%",
// //                       style: TextStyle(
// //                         fontSize: width * 0.05,
// //                         fontWeight: FontWeight.bold,
// //                         color: Colors.black,
// //                       ),
// //                     ),
// //                     Text(
// //                       "Consumed",
// //                       style: TextStyle(
// //                         fontSize: width * 0.03,
// //                         color: Colors.grey,
// //                       ),
// //                     ),
// //                   ],
// //                 ),
// //               ],
// //             ),
// //           ),
// //         ],
// //       ),
// //     );
// //   }
// // }
//
// // child: Container(
// //   width: width * 0.95,
// //   height: height * 0.2,
// //   decoration: BoxDecoration(
// //       color: AppColor.cardBackGroundBlueColor,
// //       borderRadius: BorderRadius.circular(width * 0.02),
// //       boxShadow: [
// //         BoxShadow(
// //             color: Colors.grey.withOpacity(0.4),
// //             spreadRadius: 0,
// //             blurRadius: 5,
// //             offset: Offset(0, 0)),
// //       ]),
// //   child: Row(
// //     crossAxisAlignment: CrossAxisAlignment.start,
// //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
// //     children: [
// //       SizedBox(
// //         width: width * 0.6,
// //         child: Stack(
// //           children: [
// //             Padding(
// //               padding: EdgeInsets.only(
// //                   top: height * 0.04, left: width * 0.06),
// //               child: Column(
// //                 crossAxisAlignment: CrossAxisAlignment.start,
// //                 children: [
// //                   Text(
// //                     "Today's Motivation",
// //                     style: GoogleFonts.damion(
// //                       fontSize: width * 0.055,
// //                       fontWeight: FontWeight.w500,
// //                       fontStyle: FontStyle.normal,
// //                       color: AppColor.primaryColor1,
// //                     ),
// //                     textAlign: TextAlign.start,
// //                     overflow: TextOverflow.ellipsis,
// //                   ),
// //                   SizedBox(
// //                     height: height * 0.01,
// //                   ),
// //                   MyManropeText(
// //                     text:
// //                         'Stay strong, because you are stronger than you think.',
// //                     color: AppColor.darkGreyColor,
// //                     fontSize: width * 0.04,
// //                     fontWeight: FontWeight.w600,
// //                   )
// //                 ],
// //               ),
// //             ),
// //             Padding(
// //               padding: EdgeInsets.symmetric(
// //                   vertical: height * 0.03,
// //                   horizontal: width * 0.02),
// //               child: SvgPicture.asset(
// //                   'assets/homePageIcons/tuneicon.svg'),
// //             ),
// //           ],
// //         ),
// //       ),
// //       SvgPicture.asset('assets/homePageIcons/banner1.svg'),
// //     ],
// //   ),
// // ),
// //   Center(
// //   child: CustomContainer(
// //     color: AppColor.cardBackGroundBlueColor,
// //     child: Row(
// //       crossAxisAlignment: CrossAxisAlignment.start,
// //       mainAxisAlignment: MainAxisAlignment.spaceBetween,
// //       children: [
// //         SizedBox(
// //           width: width * 0.6,
// //           child: Padding(
// //             padding: EdgeInsets.only(top: height * 0.04, left: width * 0.06),
// //             child: Column(
// //               crossAxisAlignment: CrossAxisAlignment.start,
// //               children: [
// //                 Text(
// //                   AppStrings.motivationTitle,
// //                   style: GoogleFonts.damion(
// //                     fontSize: width * 0.055,
// //                     fontWeight: FontWeight.w500,
// //                     color: AppColor.primaryColor1,
// //                   ),
// //                 ),
// //                 SizedBox(height: height * 0.01),
// //                 MyManropeText(
// //                   text: AppStrings.motivationText,
// //                   color: AppColor.darkGreyColor,
// //                   fontSize: width * 0.04,
// //                   fontWeight: FontWeight.w600,
// //                 ),
// //               ],
// //             ),
// //           ),
// //         ),
// //         Image.asset(
// //           AppSvg.motivationImage,
// //           height: height * 0.21,
// //           fit: BoxFit.fill,
// //         ),
// //       ],
// //     ),
// //   ),
// // );
