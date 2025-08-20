import 'package:desa/features/authentication/signUp/controller/sign_up_controller.dart';
import 'package:desa/utils/components/error_display/erroe_dispaly.dart';
import 'package:desa/utils/components/image/custome_network_image.dart';
import 'package:desa/utils/components/text/app_text.dart';
import 'package:desa/utils/components/warning_dispaly.dart';
import 'package:desa/utils/constants/app_colors.dart';
import 'package:desa/utils/constants/app_sizer.dart';
import 'package:desa/utils/extensions/extensions.dart';
import 'package:desa/utils/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:shimmer/shimmer.dart';

class SelectProgramScreen extends StatelessWidget {
  SelectProgramScreen({super.key});

  final controller = Get.find<SignUpController>();

  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context);
    final width = media.size.width;
    final height = media.size.height;
    return Scaffold(
      backgroundColor: AppColor.cardBackGroundBlueColor,
      appBar: AppBar(
        backgroundColor: AppColor.cardBackGroundBlueColor,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(
            Icons.arrow_back_ios,
            color: AppColor.primaryColor1,
            size: width * 0.05,
          ),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: width * 0.025),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            MyManropeText(
              text: "Select your Program :",
              color: AppColor.primaryColor1,
              fontSize: width * 0.055,
            ),

            SizedBox(height: height * 0.01),

            Expanded(child: _buildGridContent(controller, width, context)),
            // Align(
            //   alignment: Alignment.bottomCenter,
            //   child: CustomeButton(
            //     text: "Next",
            //     onPressed: () {
            //       print(controller.selectedDateOfBirth.value);
            //       context.push(AppRoutes.PERSONAL_DETAILS_SCREEN);
            //     },
            //     horizontalPadding: width * 0.425,
            //   ),
            // ),
            // SizedBox(
            //   height: height * 0.025,
            // )
            // Next button
          ],
        ),
      ),
    );
  }

  Widget _buildGridContent(
    SignUpController controller,
    double width,
    BuildContext context,
  ) {
    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.symmetric(
          vertical: AppSizer.vertical5,
          horizontal: AppSizer.horizontal15,
        ),
        child: _buildGridInfoCards(
          width,
          AppSizer.height,
          context,
          controller,
        ),
      ),
    );
  }

  Widget _buildGridInfoCards(double width, double height, BuildContext context,
      SignUpController controller) {
    return Obx(() {
      if (controller.isLoading.value) {
        // Show shimmer effect while loading
        return SizedBox(
          height: height*0.75,
          child: ListView.builder(
            physics: const NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            padding: EdgeInsets.all(width * 0.02),
            itemCount: 4,
            // Number of shimmer placeholders
            itemBuilder: (context, index) {
              return Shimmer.fromColors(
                baseColor: AppColor.shimmerBaseColor,
                highlightColor: AppColor.shimmerHighlightColor,
                child: Container(
                  decoration: BoxDecoration(
                    color: AppColor.shimmerContentColor,
                    borderRadius: BorderRadius.circular(AppSizer.width * 0.025),
                  ),
                  // margin: EdgeInsets.symmetric(horizontal: width * 0.01),
                ),
              );
            },
          ),
        );
        // return GridView.builder(
        //   physics: const NeverScrollableScrollPhysics(),
        //   shrinkWrap: true,
        //   padding: EdgeInsets.all(width * 0.02),
        //   gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        //     crossAxisCount: 2,
        //     crossAxisSpacing: width * 0.038,
        //     mainAxisSpacing: height * 0.018,
        //     childAspectRatio: width / (height * 0.32),
        //   ),
        //   itemCount: 4,
        //   // Number of shimmer placeholders
        //   itemBuilder: (context, index) {
        //     return Shimmer.fromColors(
        //       baseColor: AppColor.shimmerBaseColor,
        //       highlightColor: AppColor.shimmerHighlightColor,
        //       child: Container(
        //         decoration: BoxDecoration(
        //           color: AppColor.shimmerContentColor,
        //           borderRadius: BorderRadius.circular(AppSizer.width * 0.025),
        //         ),
        //         // margin: EdgeInsets.symmetric(horizontal: width * 0.01),
        //       ),
        //     );
        //   },
        // );
      } else if (controller.errorMessage.isNotEmpty) {
        // Show error message if there's an error
        return ErrorDisplay(
          onTap: controller.fetchNutritionAllPrograms, // Retry callback
          errorMessage: controller.errorMessage.value,
          boxHeight: height * 0.65,
        );
      } else if (controller.nutritionAllProgramData.value?.data == null ||
          controller.nutritionAllProgramData.value!.data!.isEmpty) {
        // Show "No Data" message when the list is empty
        return WarningDisplay(
          boxHeight: height * 0.65,
          iconPath: 'assets/nutritionIcons/no programs.svg',
          warningMessage: 'No Programs Found',
          subWarningMessage:
              'Please try again',
        );
      } else {
        // Show actual grid when data is loaded
        // return
        return SizedBox(
          height: height*0.76,
          width: width,
          child: ListView.builder(
            shrinkWrap: true,
            padding: EdgeInsets.all(width * 0.0),
            itemCount: controller.nutritionAllProgramData.value!.data!.length,
            itemBuilder: (context, index) {
              final program = controller.nutritionAllProgramData.value!.data![index];

              return SizedBox(
                height: height*0.3,
                child: Obx(() {
                  final isSelected = controller.selectedProgramIndex.value == index;

                  return InkWell(
                    onTap: () {
                      print(program.id);
                      controller.selectedProgramIndex.value = index;
                      controller.selectedProgramId.value =
                          program.id.toString(); // optional
                      context.push(AppRoutes.PERSONAL_DETAILS_SCREEN);
                    },
                    child: Container(
                      margin: EdgeInsets.only(bottom: height * 0.02), // Add space between items
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(AppSizer.width * 0.025),
                        border: isSelected
                            ? Border.all(color: AppColor.primaryColor1, width: 1)
                            : null,
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(AppSizer.width * 0.025),
                        child: Stack(
                          fit: StackFit.expand,
                          children: [
                            // Background image
                            CustomNetworkImage(
                              imageUrl: program.image ?? '',
                              // height: 20,
                              // width: 20,


                              fit: BoxFit.fill,
                            ),

                            // Gradient overlay
                            Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(AppSizer.width * 0.025),
                                gradient: LinearGradient(
                                  begin: Alignment.topCenter,
                                  end: Alignment.bottomCenter,
                                  colors: [
                                    const Color(0xFF2D4854).withOpacity(0.0),
                                    const Color(0xFF203139).withOpacity(0.5),
                                    const Color(0xFF1B262C),
                                  ],
                                ),
                              ),
                            ),

                            // Program Title
                            Positioned(
                              left: width * 0.03,
                              right: width * 0.03,
                              bottom: height * 0.01,
                              child: SizedBox(
                                child: MySofiaSansText(
                                  text: program.heading?.appCapitalize ?? '',
                                  color: Colors.white,
                                  maxLines: 2,
                                  fontSize: AppSizer.fontSize14,
                                ),
                              ),
                            ),

                            // Selection Indicator
                            Align(
                              alignment: Alignment.topRight,
                              child: Container(
                                margin: EdgeInsets.symmetric(
                                  horizontal: width * 0.01,
                                  vertical: height * 0.01,
                                ),
                                decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: isSelected
                                        ? AppColor.white
                                        : Colors.transparent),
                                child: Icon(
                                  isSelected
                                      ? Icons.check_circle
                                      : Icons.circle_outlined,
                                  color: isSelected ? Colors.blue : Colors.white,
                                  size: width * 0.05,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                }),
              );
            },
          ),
        );


        //   GridView.builder(
        //   physics: const NeverScrollableScrollPhysics(),
        //   shrinkWrap: true,
        //   padding: EdgeInsets.all(width * 0.02),
        //   gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        //     crossAxisCount: 2,
        //     crossAxisSpacing: width * 0.038,
        //     mainAxisSpacing: height * 0.018,
        //     childAspectRatio: width / (height * 0.32),
        //   ),
        //   itemCount: controller.nutritionAllProgramData.value!.data!.length,
        //   itemBuilder: (context, index) {
        //     final program =
        //         controller.nutritionAllProgramData.value!.data![index];
        //
        //     return Obx(() {
        //       final isSelected = controller.selectedProgramIndex.value == index;
        //
        //       return InkWell(
        //         onTap: () {
        //           print(program.id);
        //           controller.selectedProgramIndex.value = index;
        //           controller.selectedProgramId.value =
        //               program.id.toString(); // optional
        //           context.push(AppRoutes.PERSONAL_DETAILS_SCREEN);
        //         },
        //         child: Container(
        //           decoration: BoxDecoration(
        //             borderRadius: BorderRadius.circular(AppSizer.width * 0.025),
        //             border: isSelected
        //                 ? Border.all(color: AppColor.primaryColor1, width: 1)
        //                 : null,
        //           ),
        //           child: ClipRRect(
        //             borderRadius: BorderRadius.circular(AppSizer.width * 0.025),
        //             child: Stack(
        //               fit: StackFit.expand,
        //               children: [
        //                 // Background image
        //                 CustomNetworkImage(
        //                   imageUrl: program.image ?? '',
        //                   height: height,
        //                   width: width,
        //                 ),
        //
        //                 // Gradient overlay
        //                 Container(
        //                   decoration: BoxDecoration(
        //                     borderRadius:
        //                         BorderRadius.circular(AppSizer.width * 0.025),
        //                     gradient: LinearGradient(
        //                       begin: Alignment.topCenter,
        //                       end: Alignment.bottomCenter,
        //                       colors: [
        //                         const Color(0xFF2D4854).withOpacity(0.0),
        //                         const Color(0xFF203139).withOpacity(0.5),
        //                         const Color(0xFF1B262C),
        //                       ],
        //                     ),
        //                   ),
        //                 ),
        //
        //                 // Program Title
        //                 Positioned(
        //                   left: width * 0.03,
        //                   right: width * 0.03,
        //                   bottom: height * 0.01,
        //                   child: SizedBox(
        //                     child: MySofiaSansText(
        //                       text: program.heading?.appCapitalize ?? '',
        //                       color: Colors.white,
        //                       maxLines: 2,
        //                       fontSize: AppSizer.fontSize14,
        //                     ),
        //                   ),
        //                 ),
        //
        //                 // Selection Indicator
        //                 Align(
        //                   alignment: Alignment.topRight,
        //                   child: Container(
        //                     margin: EdgeInsets.symmetric(
        //                       horizontal: width * 0.01,
        //                       vertical: height * 0.01,
        //                     ),
        //                     decoration: BoxDecoration(
        //
        //                         // border: Border.all(color: Colors.white),
        //                         shape: BoxShape.circle,
        //                         color: isSelected
        //                             ? AppColor.white
        //                             : Colors.transparent),
        //                     child: Icon(
        //                       isSelected
        //                           ? Icons.check_circle
        //                           : Icons.circle_outlined,
        //                       color: isSelected ? Colors.blue : Colors.white,
        //                       size: width * 0.05,
        //                     ),
        //                   ),
        //                 ),
        //               ],
        //             ),
        //           ),
        //         ),
        //       );
        //     });
        //   },
        // );

        // return GridView.builder(
        //   physics: const NeverScrollableScrollPhysics(),
        //   shrinkWrap: true,
        //   padding: EdgeInsets.all(width * 0.02),
        //   gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        //     crossAxisCount: 2,
        //     crossAxisSpacing: width * 0.038,
        //     mainAxisSpacing: height * 0.018,
        //     childAspectRatio: width / (height * 0.32),
        //   ),
        //   itemCount: controller.nutritionAllProgramData.value!.data!.length,
        //   itemBuilder: (context, index) {
        //     final program =
        //         controller.nutritionAllProgramData.value!.data![index];
        //     return InkWell(
        //       onTap: () {
        //
        //       },
        //       child: Container(
        //         decoration: BoxDecoration(
        //           borderRadius: BorderRadius.circular(AppSizer.width * 0.025),
        //         ),
        //         child: ClipRRect(
        //           borderRadius: BorderRadius.circular(AppSizer.width * 0.025),
        //           child: Stack(
        //             fit: StackFit.expand,
        //             children: [
        //               CustomNetworkImage(
        //                 imageUrl: program.image ?? '',
        //                 height: height,
        //                 width: width,
        //               ),
        //
        //               // -- Gradient
        //               Container(
        //                 width: double.infinity,
        //                 decoration: BoxDecoration(
        //                   borderRadius:
        //                       BorderRadius.circular(AppSizer.width * 0.025),
        //                   gradient: LinearGradient(
        //                     begin: Alignment.topCenter,
        //                     end: Alignment.bottomCenter,
        //                     colors: [
        //                       const Color(0xFF2D4854).withOpacity(0.0),
        //                       const Color(0xFF203139).withOpacity(0.5),
        //                       const Color(0xFF1B262C),
        //                       // -- Previous Gradient
        //                       // const Color(0xFF193167).withOpacity(0.0),
        //                       // const Color(0xFF193167),
        //                     ],
        //                   ),
        //                 ),
        //               ),
        //               Positioned(
        //                 left: width * 0.03,
        //                 right: width * 0.03,
        //                 bottom: height * 0.01,
        //                 child: SizedBox(
        //                   width: width * 0.4,
        //                   child: MySofiaSansText(
        //                     text: program.heading?.appCapitalize ?? '',
        //                     color: Colors.white,
        //                     maxLines: 2,
        //                     fontSize: AppSizer.fontSize14,
        //                   ),
        //                 ),
        //               ),
        //             ],
        //           ),
        //         ),
        //       ),
        //     );
        //   },
        // );
      }
    });
  }
}
