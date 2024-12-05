import 'package:desa/features/home/controllers/home_controller.dart';
import 'package:desa/features/home/views/widgets/diet_summery_container.dart';
import 'package:desa/features/progress/controllers/my_nutrition_diary_controller.dart';
import 'package:desa/utils/components/buttons/customeElevatedButton.dart';
import 'package:desa/utils/components/error_display/erroe_dispaly.dart';
import 'package:desa/utils/components/text/app_text.dart';
import 'package:desa/utils/components/warning_dispaly.dart';
import 'package:desa/utils/constants/app_colors.dart';
import 'package:desa/utils/constants/app_sizer.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shimmer/shimmer.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class DietSummaryList extends StatelessWidget {
  final PageController _pageController = PageController(viewportFraction: 0.88);
  final List<Color> progressColors = [
    AppColor.cardGreen,
    AppColor.primaryColor1,
    AppColor.cardOrange,
    AppColor.cardYellow,
  ];

  DietSummaryList({super.key});

  @override
  Widget build(BuildContext context) {
    MyNutritionDiaryController controller =
        Get.put(MyNutritionDiaryController());
    Future.microtask(() => controller
        .fetchDietSummaryData()); // Ensure data fetch starts immediately
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    return Column(
      children: [
        SizedBox(
          width: width,
          height: height * 0.14,
          child: Obx(() {
            if (controller.isLoadingDietSummary.value) {
              // Shimmer effect for loading
              return _buildShimmerEffect(width, height);
            } else if (controller.errorMessageDietSummary.isNotEmpty) {
              // Error state with retry logic
              return Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  MyManropeText(
                    text: 'Oops! Something Went Wrong.',
                    fontWeight: FontWeight.w800,
                    fontSize: AppSizer.fontSize14,
                    color: Colors.red,
                  ),
                  SizedBox(
                    height: height * 0.005,
                  ),
                  SizedBox(
                    width: width * 0.6,
                    child: MyManropeText(
                      text: controller.errorMessageDietSummary.value,
                      textAlign: TextAlign.center,
                      fontSize: AppSizer.fontSize11,
                      fontWeight: FontWeight.w600,
                      color: AppColor.greyTextColor,
                      maxLines: 3,
                    ),
                  ),
                  SizedBox(
                    height: height * 0.005,
                  ),

                  SizedBox(
                    height: height * 0.04,
                    child: CustomeButton(
                      text: "Try Again".toUpperCase(),
                      colour: AppColor.primaryColor4,
                      textColour: AppColor.primaryColor1,
                      onPressed: () {
                        controller.fetchDietSummaryData();
                      },
                      // Pass the onTap callback
                      horizontalPadding: width * 0.035,
                      verticalPadding: height * 0.00,
                      transparent: true,
                      borderRadius: width * 0.012,
                      borderWidth: width * 0.002,
                      textSize: AppSizer.fontSize10,
                    ),
                  ),
                  // ErrorDisplay(
                  //   boxHeight: height*0.4,
                  //   errorMessage: controller.errorMessageDietSummary.value,
                  //   onTap: () => controller.fetchDietSummaryData(),
                  // ),
                ],
              );
            } else if (controller.dietSummaries.isEmpty) {
              // No data state
              return Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  MyManropeText(
                    text: 'No diet summaries available',
                    fontWeight: FontWeight.w800,
                    fontSize: AppSizer.fontSize14,
                    color: Colors.yellow.shade900,
                  ),
                  SizedBox(
                    height: height * 0.005,
                  ),
                  SizedBox(
                    width: width * 0.6,
                    child: MyManropeText(
                      text: "Please check back later or try again.",
                      textAlign: TextAlign.center,
                      fontSize: AppSizer.fontSize11,
                      fontWeight: FontWeight.w600,
                      color: AppColor.greyTextColor,
                      maxLines: 3,
                    ),
                  ),
                  SizedBox(
                    height: height * 0.005,
                  ),
                ],
              );

              //   const WarningDisplay(
              //   warningMessage: "No diet summaries available.",
              // );
            } else {
              // Data rendering state
              return PageView.builder(
                controller: _pageController,
                padEnds: false,
                scrollDirection: Axis.horizontal,
                physics: const BouncingScrollPhysics(),
                itemCount: controller.dietSummaries.length,
                itemBuilder: (context, index) {
                  final summary = controller.dietSummaries[index];
                  return Align(
                    alignment: Alignment.centerLeft,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        DietSummaryContainer(
                          title: summary.title,
                          mainContent: summary.mainContent,
                          subtitle: summary.subtitle,
                          progress: summary.progress,
                          progressColor: progressColors[index],
                        ),
                        if (index != controller.dietSummaries.length - 1) ...[
                          SizedBox(width: width * 0.012),
                          VerticalDivider(
                            indent: height * 0.016,
                            endIndent: height * 0.016,
                          ),
                        ],
                      ],
                    ),
                  );
                },
              );
            }
          }),
        ),

        SizedBox(height: height * 0.02),
        Obx(() {
          int itemCount = controller.dietSummaries.isEmpty
              ? 0
              : controller.dietSummaries.length;

          // Ensure itemCount is not NaN or Infinity
          itemCount = itemCount.isFinite ? itemCount : 0;

          return controller.isLoadingDietSummary.value
              ? SizedBox()
              : SmoothPageIndicator(
                  controller: _pageController,
                  count: itemCount, // Ensure count is a valid integer
                  effect: ExpandingDotsEffect(
                    expansionFactor: 3,
                    dotHeight: 4,
                    dotWidth: 10,
                    activeDotColor: AppColor.primaryColor1,
                    dotColor: AppColor.primaryColor2.withOpacity(0.3),
                  ),
                );
        }),

        // Obx(() {
        //   return SmoothPageIndicator(
        //     controller: _pageController,
        //     count: controller.dietSummaries.length,
        //     effect: ExpandingDotsEffect(
        //       expansionFactor: 3,
        //       dotHeight: 4,
        //       dotWidth: 10,
        //       activeDotColor: AppColor.primaryColor1,
        //       dotColor: AppColor.primaryColor2.withOpacity(0.3),
        //     ),
        //   );
        // }),
      ],
    );
  }

  Widget _buildShimmerEffect(double width, double height) {
    return ListView.builder(
      scrollDirection: Axis.horizontal,
      itemCount: 3,
      itemBuilder: (context, index) {
        return Padding(
          padding: EdgeInsets.only(right: width * 0.02),
          child: Shimmer.fromColors(
            baseColor: Colors.grey[300]!,
            highlightColor: Colors.grey[100]!,
            child: Container(
              width: width * 0.67,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          ),
        );
      },
    );
  }
}

// class DietSummaryList extends StatelessWidget {
//   final PageController _pageController = PageController(viewportFraction: 0.88);
//
//   final List<Color> progressColors = [
//     AppColor.cardGreen,
//     AppColor.primaryColor1,
//     AppColor.cardOrange,
//     AppColor.cardYellow,
//   ];
//
//   DietSummaryList({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     MyNutritionDiaryController controller = Get.put(MyNutritionDiaryController());
//     controller.fetchDietSummaryData();  // Fetch data
//     final height = MediaQuery.of(context).size.height;
//     final width = MediaQuery.of(context).size.width;
//     return Column(
//       children: [
//         SizedBox(
//           width: width,
//           height: height * 0.13,
//           child: Obx(
//                 () {
//               if (controller.isLoadingDietSummary.value) {
//                 return Center(child: CircularProgressIndicator());
//               }
//               return PageView.builder(
//                 controller: _pageController,
//                 padEnds: false,
//                 scrollDirection: Axis.horizontal,
//                 physics: const BouncingScrollPhysics(),
//                 itemCount: controller.dietSummaries.length,
//                 itemBuilder: (context, index) {
//                   final summary = controller.dietSummaries[index];
//                   return Align(
//                     alignment: Alignment.centerLeft,
//                     child: Row(
//                       mainAxisAlignment: MainAxisAlignment.start,
//                       mainAxisSize: MainAxisSize.min,
//                       children: [
//                         DietSummaryContainer(
//                           title: summary.title,
//                           mainContent: summary.mainContent,
//                           subtitle: summary.subtitle,
//                           progress: summary.progress,
//                           progressColor: progressColors[index],
//                         ),
//                         if (index != 3) ...[
//                           SizedBox(width: width * 0.012),
//                           VerticalDivider(
//                             indent: height * 0.016,
//                             endIndent: height * 0.016,
//                           ),
//                         ],
//                       ],
//                     ),
//                   );
//                 },
//               );
//             },
//           ),
//         ),
//         SizedBox(height: height * 0.02),
//         Obx(
//               () => SmoothPageIndicator(
//             controller: _pageController,
//             count: controller.dietSummaries.length,
//             effect: ExpandingDotsEffect(
//               expansionFactor: 3,
//               dotHeight: 4,
//               dotWidth: 10,
//               activeDotColor: AppColor.primaryColor1,
//               dotColor: AppColor.primaryColor2.withOpacity(0.3),
//             ),
//           ),
//         ),
//       ],
//     );
//   }
// }

// class DietSummaryList extends StatelessWidget {
//
//
//   final PageController _pageController = PageController(viewportFraction: 0.88);
//
//   // final HomeController controller = Get.find<HomeController>();
//
//   final List<Color> progressColors = [
//     AppColor.cardGreen,
//     AppColor.primaryColor1,
//     AppColor.cardOrange,
//     AppColor.cardYellow,
//
//   ];
//   DietSummaryList({super.key});
//   @override
//   Widget build(BuildContext context) {
//     MyNutritionDiaryController controller = Get.put(MyNutritionDiaryController());
//     controller.fetchDietSummaryData();
//     final height = MediaQuery.of(context).size.height;
//     final width = MediaQuery.of(context).size.width;
//
//     return Column(
//       children: [
//         SizedBox(
//           width: width,
//           height: height * 0.13,
//           child: PageView.builder(
//             controller: _pageController,
//             padEnds: false,
//             scrollDirection: Axis.horizontal,
//             physics: const BouncingScrollPhysics(),
//             itemCount: controller.dietSummaries.length,
//             itemBuilder: (context, index) {
//               final summary = controller.dietSummaries.value[index];
//               return Align(
//                 alignment: Alignment.centerLeft,
//                 child: Row(
//                   mainAxisAlignment: MainAxisAlignment.start,
//                   mainAxisSize: MainAxisSize.min,
//                   children: [
//                     DietSummaryContainer(
//                       title: summary.title,
//                       mainContent: summary.mainContent,
//                       subtitle: summary.subtitle,
//                       progress: summary.progress,
//                       progressColor: progressColors[index],
//                     ),
//                     if (index != 3) ...[
//                       SizedBox(width: width * 0.012),
//                       VerticalDivider(
//                         indent: height * 0.016,
//                         endIndent: height * 0.016,
//                       ),
//                     ],
//                   ],
//                 ),
//               );
//             },
//           ),
//         ),
//         SizedBox(height: height * 0.02),
//         SmoothPageIndicator(
//           controller: _pageController,
//           count: controller.dietSummaries.length,
//           effect: ExpandingDotsEffect(
//             expansionFactor: 3,
//             dotHeight: 4,
//             dotWidth: 10,
//             activeDotColor: AppColor.primaryColor1,
//             dotColor: AppColor.primaryColor2.withOpacity(0.3),
//           ),
//         ),
//       ],
//     );
//   }
// }

// class DietSummaryList extends StatefulWidget {
//   @override
//   _DietSummaryListState createState() => _DietSummaryListState();
// }
//
// class _DietSummaryListState extends State<DietSummaryList> {
//   final CarouselController _carouselController = CarouselController();
//   final ValueNotifier<int> _currentIndexNotifier = ValueNotifier<int>(0);
//
//   // List of data for each summary item
//   final List<Map<String, dynamic>> dietSummaries = [
//     {
//       "title": "Calories:",
//       "mainContent": "250 kcal",
//       "subtitle": "2000 kcal",
//       "progress": 0.86,
//       "borderColor": AppColor.cardGreen,
//       "progressColor": AppColor.cardGreen,
//       "shadowColor": Colors.greenAccent,
//     },
//     {
//       "title": "Protein:",
//       "mainContent": "50 g",
//       "subtitle": "100 g",
//       "progress": 0.5,
//       "borderColor": AppColor.cardOrange,
//       "progressColor": AppColor.cardOrange,
//       "shadowColor": AppColor.cardOrange,
//     },
//     {
//       "title": "Fats:",
//       "mainContent": "30 g",
//       "subtitle": "70 g",
//       "progress": 0.4,
//       "borderColor": Colors.red,
//       "progressColor": Colors.redAccent,
//       "shadowColor": Colors.redAccent,
//     },
//     {
//       "title": "Carbs:",
//       "mainContent": "300 g",
//       "subtitle": "500 g",
//       "progress": 0.6,
//       "borderColor": Colors.blue,
//       "progressColor": Colors.blueAccent,
//       "shadowColor": Colors.lightBlueAccent,
//     },
//   ];
//
//   @override
//   Widget build(BuildContext context) {
//     final height = MediaQuery.of(context).size.height;
//
//     return Column(
//       children: [
//         Padding(
//
//           padding: const EdgeInsets.only(left: 0.0), // Shift carousel to the left
//           child: CarouselSlider.builder(
//             itemCount: dietSummaries.length,
//             carouselController: _carouselController,
//             options: CarouselOptions(
//               height: height * 0.13,
//               enlargeCenterPage: true,
//               viewportFraction: 0.8, // Show only part of the next item on the right
//               onPageChanged: (index, reason) {
//                 _currentIndexNotifier.value = index;
//               },
//             ),
//             itemBuilder: (context, index, realIndex) {
//               final summary = dietSummaries[index];
//               return DietSummaryContainer(
//                 title: summary["title"],
//                 mainContent: summary["mainContent"],
//                 subtitle: summary["subtitle"],
//                 progress: summary["progress"],
//                 borderColor: summary["borderColor"],
//                 progressColor: summary["progressColor"],
//                 shadowColor: summary["shadowColor"],
//               );
//             },
//           ),
//         ),
//         SizedBox(height: 10), // Spacing between the Carousel and the indicator
//         ValueListenableBuilder<int>(
//           valueListenable: _currentIndexNotifier,
//           builder: (context, currentIndex, child) => AnimatedSmoothIndicator(
//             activeIndex: currentIndex,
//             count: dietSummaries.length,
//             effect: WormEffect(
//               dotHeight: 8,
//               dotWidth: 8,
//               activeDotColor: AppColor.cardGreen,
//               dotColor: Colors.grey.withOpacity(0.3),
//             ),
//           ),
//         ),
//       ],
//     );
//   }
// }

// class DietSummaryList extends StatelessWidget {
//   final PageController _pageController = PageController(viewportFraction: 0.88);
//
//   // List of data for each summary item
//   final List<Map<String, dynamic>> dietSummaries = [
//     {
//       "title": "Calories:",
//       "mainContent": "250 kcal",
//       "subtitle": "2000 kcal",
//       "progress": 0.86,
//       "borderColor": AppColor.cardGreen,
//       "progressColor": AppColor.cardGreen,
//       "shadowColor": Colors.greenAccent,
//     },
//     {
//       "title": "Protein:",
//       "mainContent": "50 g",
//       "subtitle": "100 g",
//       "progress": 0.5,
//       "borderColor": AppColor.cardOrange,
//       "progressColor": AppColor.cardOrange,
//       "shadowColor": AppColor.cardOrange,
//     },
//     {
//       "title": "Fats:",
//       "mainContent": "30 g",
//       "subtitle": "70 g",
//       "progress": 0.4,
//       "borderColor": Colors.red,
//       "progressColor": Colors.redAccent,
//       "shadowColor": Colors.redAccent,
//     },
//     {
//       "title": "Carbs:",
//       "mainContent": "300 g",
//       "subtitle": "500 g",
//       "progress": 0.6,
//       "borderColor": Colors.blue,
//       "progressColor": Colors.blueAccent,
//       "shadowColor": Colors.lightBlueAccent,
//     },
//   ];
//
//   DietSummaryList({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     final height = MediaQuery.of(context).size.height;
//     final width = MediaQuery.of(context).size.width;
//     return Column(
//       children: [
//         SingleChildScrollView(
//           scrollDirection: Axis.horizontal,
//           child: SizedBox(
//             width: width * 0.9, // Dynamic width based on item count
//             height: height * 0.13,
//             child: PageView.builder(
//               controller: _pageController,
//               scrollDirection: Axis.horizontal,
//               itemCount: dietSummaries.length,
//               itemBuilder: (context, index) {
//                 final summary = dietSummaries[index];
//                 return Align(
//                   alignment: Alignment.centerLeft,
//                   child: Row(
//                     mainAxisAlignment: MainAxisAlignment.start,
//                     mainAxisSize: MainAxisSize.min,
//                     children: [
//                       DietSummaryContainer(
//                         title: summary["title"],
//                         mainContent: summary["mainContent"],
//                         subtitle: summary["subtitle"],
//                         progress: summary["progress"],
//                         // borderColor: summary["borderColor"],
//                         progressColor: summary["progressColor"],
//                         // shadowColor: summary["shadowColor"],
//                       ),
//                       SizedBox(
//                         width: width * 0.02,
//                       ),
//                       VerticalDivider(),
//                     ],
//                   ),
//                 );
//               },
//             ),
//           ),
//         ),
//
//         SizedBox(height: height * 0.02),
//         // Spacing between the PageView and the indicator
//
//         SmoothPageIndicator(
//           controller: _pageController,
//           count: dietSummaries.length,
//           effect: ExpandingDotsEffect(
//             expansionFactor: 3,
//             // Adjusts the size of the active dot
//             dotHeight: 8,
//             dotWidth: 10,
//             activeDotColor: AppColor.primaryColor1,
//             dotColor: AppColor.primaryColor2.withOpacity(0.3),
//           ),
//         ),
//       ],
//     );
//   }
// }

// SizedBox(
//   height: height * 0.13,
//   child: PageView.builder(
//     controller: _pageController,
//     scrollDirection: Axis.horizontal,
//     itemCount: dietSummaries.length,
//     physics: PageScrollPhysics(), // Smooth scroll physics
//     itemBuilder: (context, index) {
//       final summary = dietSummaries[index];
//       return Align(
//         alignment: Alignment.centerLeft,
//         child: Container(
//           // color: Colors.red,
//           width: 260, // Set a fixed width for DietSummaryContainer
//           child: Row(
//             children: [
//               DietSummaryContainer(
//                 title: summary["title"],
//                 mainContent: summary["mainContent"],
//                 subtitle: summary["subtitle"],
//                 progress: summary["progress"],
//                 borderColor: summary["borderColor"],
//                 progressColor: summary["progressColor"],
//                 shadowColor: summary["shadowColor"],
//               ),
//             ],
//           ),
//         ),
//       );
//     },
//   ),
// ),
