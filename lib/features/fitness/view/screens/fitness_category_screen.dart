import 'package:desa/features/fitness/controllers/fitness_category_controller.dart';
import 'package:desa/utils/components/error_display/erroe_dispaly.dart';
import 'package:desa/utils/components/expandableTextWidget/expandableTextWidget.dart';
import 'package:desa/utils/components/image/app_cache_image.dart';
import 'package:desa/utils/components/snackbar/app_snackbar.dart';
import 'package:desa/utils/components/text/app_text.dart';
import 'package:desa/utils/constants/app_colors.dart';
import 'package:desa/utils/constants/app_sizer.dart';
import 'package:desa/utils/constants/app_svg.dart';
import 'package:desa/utils/loaders/shimmer/fitness_category_shimmer.dart';
import 'package:desa/utils/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:shimmer/shimmer.dart';

class FitnessCategoryScreen extends StatefulWidget {
  final String id;

  const FitnessCategoryScreen({
    super.key,
    required this.id,
  });

  @override
  State<FitnessCategoryScreen> createState() => _FitnessCategoryScreenState();
}

class _FitnessCategoryScreenState extends State<FitnessCategoryScreen> {
  late FitnessCategoryController controller;

  @override
  void initState() {
    controller = Get.put(FitnessCategoryController());
    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.fetchCategory(context, widget.id);
    });

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;

    SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
      statusBarColor: AppColor.transparent,
      statusBarIconBrightness: Brightness.light,
    ));

    return Scaffold(
      body: Obx(
        () {
          // If loading
          if (controller.isLoading) {
            return const FitnessCategoryShimmer();
          }
          // If error
          else if (controller.errorMessage != "") {
            return ErrorDisplay(
              onTap: () => controller.fetchCategory(context, widget.id),
              errorMessage: controller.errorMessage,
              boxHeight: height * 0.7,
            );
          }
          // If No Data -- Managed Under Data
          // if (!controller.isCategoriesLoading &&
          //     controller.categories.isEmpty) {}
          else {
            // If Data
            return Stack(
              children: [
                AppCacheImage(
                  image: controller.category.categoryBgImage!,
                  isNetworkImage: controller.category.categoryBgImage != "",
                  width: width,
                  height: height,
                  errorWidget: SvgPicture.asset(
                    AppSvg.meditationLibraryBg,
                    fit: BoxFit.cover,
                  ),
                  // errorWidget: Image.asset(
                  //   "assets/fitness/calmCorner.png",
                  //   //   "assets/fitness/exercies_bg.png",
                  //   width: width,
                  //   height: height,
                  // ),
                  progressIndicatorWidget: Shimmer.fromColors(
                    baseColor: Colors.grey[200]!,
                    highlightColor: Colors.grey[300]!,
                    child: Container(
                      width: width,
                      height: height,
                      color: AppColor.black,
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: AppSizer.horizontal20,
                    vertical: AppSizer.vertical8,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: height * 0.04),
                      InkWell(
                        onTap: () => context.pop(),
                        child: Padding(
                          padding: EdgeInsets.only(
                            top: AppSizer.vertical10,
                            bottom: AppSizer.vertical10,
                            right: AppSizer.horizontal20,
                          ),
                          child: Icon(
                            Icons.arrow_back_ios_new,
                            size: width * 0.045,
                          ),
                        ),
                      ),

                      SizedBox(height: height * 0.04),
                      MySofiaSansText(
                        text: controller.category.categoryHeading ?? "",
                        // text: AppStrings.fitzone,
                        fontSize: AppSizer.fontSize30,
                        height: width * 0.0032,
                        fontWeight: FontWeight.w800,
                      ),
                      SizedBox(height: height * 0.01),
                      ExpandableText(
                        description:
                            controller.category.categorySubHeading ?? "",
                      ),
                      // MyManropeText(
                      //   text: controller.category.categorySubHeading ?? "",
                      //   //    text: AppStrings.fitzoneTitle,
                      //   color: AppColor.bodyTextColor,
                      //   height: width * 0.004,
                      //   fontWeight: FontWeight.w700,
                      //   fontSize: AppSizer.fontSize12,
                      // ),
                      SizedBox(height: height * 0.04),
                      buildSections(
                        context: context,
                        svg: AppSvg.book,
                        heading:
                            controller.category.introduction?.heading ?? "Null",
                        subHeading:
                            controller.category.introduction?.subHeading ??
                                "Null",
                        onTap: () => context.push(
                          AppRoutes.introductionScreen,
                          extra: {
                            'from': "fitness",
                            'id': widget.id.toString(),
                          },
                        ),
                        isDataNull: controller.category.introduction != null,
                      ),
                      SizedBox(height: height * 0.022),
                      buildSections(
                        context: context,
                        svg: AppSvg.play,
                        heading: controller.category.session?.heading ?? "Null",
                        subHeading:
                            controller.category.session?.subHeading ?? "Null",
                        onTap: () => context.push(
                          AppRoutes.fitnessSessionsScreen,
                          extra: widget.id,
                        ),
                        isDataNull: controller.category.session != null,
                      ),
                    ],
                  ),
                ),
              ],
            );
          }
        },
      ),
    );
  }

  Widget buildSections({
    required BuildContext context,
    required String svg,
    required String heading,
    required String subHeading,
    required VoidCallback onTap,
    required bool isDataNull,
  }) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return GestureDetector(
      onTap: !isDataNull
          ? () {
              AppSnackBar.showWarning(
                context: context,
                title: "OnSnap!",
                message: "Data is Null",
              );
            }
          : onTap,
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
                SizedBox(
                  width: width * 0.6,
                  child: MySofiaSansText(
                    text: heading,
                    fontSize: AppSizer.fontSize15,
                    fontWeight: FontWeight.w900,
                    maxLines: 1,
                  ),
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
            Visibility(
              visible: isDataNull,
              child: SvgPicture.asset(AppSvg.arrow),
            ),
          ],
        ),
      ),
    );
  }
}










// import 'package:desa/features/fitness/controllers/fitness_category_controller.dart';
// import 'package:desa/features/fitness/controllers/fitness_categories_controller.dart';
// import 'package:desa/utils/components/background/custom_background_widget.dart';
// import 'package:desa/utils/components/error_display/erroe_dispaly.dart';
// import 'package:desa/utils/components/expandableTextWidget/expandableTextWidget.dart';
// import 'package:desa/utils/components/snackbar/app_snackbar.dart';
// import 'package:desa/utils/components/text/app_text.dart';
// import 'package:desa/utils/constants/app_colors.dart';
// import 'package:desa/utils/constants/app_sizer.dart';
// import 'package:desa/utils/constants/app_svg.dart';
// import 'package:desa/utils/loaders/shimmer/fitness_category_shimmer.dart';
// import 'package:desa/utils/routes/app_pages.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_svg/flutter_svg.dart';
// import 'package:get/get.dart';
// import 'package:go_router/go_router.dart';

// class FitnessCategoryScreen extends StatefulWidget {
//   final String id;

//   const FitnessCategoryScreen({
//     super.key,
//     required this.id,
//   });

//   @override
//   State<FitnessCategoryScreen> createState() => _FitnessCategoryScreenState();
// }

// class _FitnessCategoryScreenState extends State<FitnessCategoryScreen> {
//   late FitnessCategoryController controller;

//   @override
//   void initState() {
//     controller = Get.put(FitnessCategoryController());
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       controller.fetchCategory(context, widget.id);
//     });

//     super.initState();
//   }

//   @override
//   Widget build(BuildContext context) {
//     final height = MediaQuery.sizeOf(context).height;
//     final width = MediaQuery.sizeOf(context).width;

//     return Obx(
//       () => CustomWidgetFromBackGround(
//         isNetworkImage: true,
//         //   backgroundImage: "assets/fitness/Exerise.svg",
//         backgroundImage: controller.category.categoryBgImage ?? "",

//         child: Obx(
//           () {
//             // If loading
//             if (controller.isLoading) {
//               return const FitnessCategoryShimmer();
//             }
//             // If error
//             else if (controller.errorMessage != "") {
//               return ErrorDisplay(
//                 onTap: () => controller.fetchCategory(context, widget.id),
//                 errorMessage: controller.errorMessage,
//                 boxHeight: height * 0.7,
//               );
//             }
//             // If No Data -- Managed Under Data
//             // if (!controller.isCategoriesLoading &&
//             //     controller.categories.isEmpty) {}
//             else {
//               // If Data
//               return Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   SizedBox(height: height * 0.18),
//                   MySofiaSansText(
//                     text: controller.category.categoryHeading ?? "",
//                     // text: AppStrings.fitzone,
//                     fontSize: AppSizer.fontSize30,
//                     height: width * 0.0032,
//                     fontWeight: FontWeight.w800,
//                   ),
//                   SizedBox(height: height * 0.01),
//                   ExpandableText(
//                     description: controller.category.categorySubHeading ?? "",
//                   ),
//                   // MyManropeText(
//                   //   text: controller.category.categorySubHeading ?? "",
//                   //   //    text: AppStrings.fitzoneTitle,
//                   //   color: AppColor.bodyTextColor,
//                   //   height: width * 0.004,
//                   //   fontWeight: FontWeight.w700,
//                   //   fontSize: AppSizer.fontSize12,
//                   // ),
//                   SizedBox(height: height * 0.04),
//                   buildSections(
//                     context: context,
//                     svg: AppSvg.book,
//                     heading:
//                         controller.category.introduction?.heading ?? "Null",
//                     subHeading:
//                         controller.category.introduction?.subHeading ?? "Null",
//                     onTap: () => context.push(
//                       AppRoutes.introductionScreen,
//                       extra: {
//                         'from': "fitness",
//                         'id': widget.id.toString(),
//                       },
//                     ),
//                     isDataNull: controller.category.introduction != null,
//                   ),
//                   SizedBox(height: height * 0.022),
//                   buildSections(
//                     context: context,
//                     svg: AppSvg.play,
//                     heading: controller.category.session?.heading ?? "Null",
//                     subHeading:
//                         controller.category.session?.subHeading ?? "Null",
//                     onTap: () => context.push(
//                       AppRoutes.fitnessSessionsScreen,
//                       extra: widget.id,
//                     ),
//                     isDataNull: controller.category.session != null,
//                   ),
//                 ],
//               );
//             }
//           },
//         ),
//       ),
//     );
//   }

//   Widget buildSections({
//     required BuildContext context,
//     required String svg,
//     required String heading,
//     required String subHeading,
//     required VoidCallback onTap,
//     required bool isDataNull,
//   }) {
//     final height = MediaQuery.sizeOf(context).height;
//     final width = MediaQuery.sizeOf(context).width;
//     return GestureDetector(
//       onTap: !isDataNull
//           ? () {
//               AppSnackBar.showWarning(
//                 context: context,
//                 title: "OnSnap!",
//                 message: "Data is Null",
//               );
//             }
//           : onTap,
//       child: Container(
//         padding: EdgeInsets.symmetric(
//           horizontal: AppSizer.horizontal15,
//           vertical: AppSizer.vertical8,
//         ),
//         decoration: BoxDecoration(
//           color: AppColor.white,
//           borderRadius: BorderRadius.circular(8),
//           boxShadow: [
//             BoxShadow(
//               color: AppColor.black.withOpacity(0.1),
//               offset: Offset.zero,
//               blurRadius: 3.0,
//               spreadRadius: 0.0,
//             ),
//           ],
//         ),
//         child: Row(
//           children: [
//             SvgPicture.asset(svg),
//             SizedBox(width: width * 0.04),
//             Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 SizedBox(
//                   width: width * 0.6,
//                   child: MySofiaSansText(
//                     text: heading,
//                     fontSize: AppSizer.fontSize15,
//                     fontWeight: FontWeight.w900,
//                     maxLines: 1,
//                   ),
//                 ),
//                 SizedBox(height: height * 0.004),
//                 SizedBox(
//                   width: width * 0.6,
//                   child: MyManropeText(
//                     text: subHeading,
//                     color: AppColor.bodyTextColor,
//                     height: width * 0.004,
//                     fontWeight: FontWeight.w700,
//                     fontSize: AppSizer.fontSize10,
//                   ),
//                 ),
//               ],
//             ),
//             const Spacer(),
//             Visibility(
//               visible: isDataNull,
//               child: SvgPicture.asset(AppSvg.arrow),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
