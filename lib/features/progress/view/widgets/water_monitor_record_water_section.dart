import 'package:desa/features/progress/controllers/water_goal_controller.dart';
import 'package:desa/features/progress/controllers/wave_animation_controller.dart';
import 'package:desa/utils/components/error_display/erroe_dispaly.dart';
import 'package:desa/utils/components/text/app_text.dart';
import 'package:desa/utils/constants/app_colors.dart';
import 'package:desa/utils/constants/app_images.dart';
import 'package:desa/utils/constants/app_sizer.dart';
import 'package:desa/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

class WaterMonitorRecordWaterSection extends StatefulWidget {
  const WaterMonitorRecordWaterSection({super.key});

  @override
  State<WaterMonitorRecordWaterSection> createState() =>
      _WaterMonitorRecordWaterSectionState();
}

class _WaterMonitorRecordWaterSectionState
    extends State<WaterMonitorRecordWaterSection> {
  late WaterGoalController controller;
  @override
  void initState() {
    Get.put(WaveController());
    controller = Get.put(WaterGoalController());
    controller.fetchWaterGoal(context);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    final waveController = WaveController.instance;
    return Padding(
      padding: EdgeInsets.symmetric(vertical: height * 0.04),
      child: SizedBox(
        height: height * 0.5,
        child: Obx(() {
          return Column(
            children: [
              if (controller.isGoalLoading) ...[
                SizedBox(
                  height: height * 0.5,
                  child: const Center(
                    child: CircularProgressIndicator(),
                  ),
                )
              ] else if (controller.waterGoalErrorMessage != "") ...[
                ErrorDisplay(
                  onTap: () => controller.fetchWaterGoal(context),
                  errorMessage: controller.waterGoalErrorMessage,
                  boxHeight: height * 0.5,
                )
              ] else
                Expanded(
                  child: Stack(
                    children: [
                      // Animated Wave 1
                      AnimatedBuilder(
                        animation: waveController.wave1Controller,
                        builder: (context, child) {
                          final offset =
                              (waveController.wave1Controller.value * width) -
                                  width;
                          return AnimatedBuilder(
                            animation: waveController.waveHeightAnimation,
                            builder: (context, child) {
                              return Positioned(
                                left: offset,
                                bottom:
                                    waveController.waveHeightAnimation.value,
                                child: Image.asset(
                                  AppImages.wave1,
                                  width: width * 2,
                                  height: height * 0.24,
                                  fit: BoxFit.cover,
                                ),
                              );
                            },
                          );
                        },
                      ),
                      // Animated Wave 2
                      AnimatedBuilder(
                        animation: waveController.wave2Controller,
                        builder: (context, child) {
                          final offset =
                              (1 - waveController.wave2Controller.value) *
                                  width;
                          return AnimatedBuilder(
                            animation: waveController.waveHeightAnimation,
                            builder: (context, child) {
                              return Positioned(
                                left: offset - width,
                                bottom:
                                    waveController.waveHeightAnimation.value,
                                child: Image.asset(
                                  AppImages.wave2,
                                  width: width * 2,
                                  height: height * 0.24,
                                  fit: BoxFit.cover,
                                ),
                              );
                            },
                          );
                        },
                      ),
                      // -- Background Animated Container
                      // Positioned(
                      //   bottom: 0,
                      //   child: AnimatedBuilder(
                      //     animation: waveController.containerHeightAnimation,
                      //     builder: (context, child) {
                      //       return Container(
                      //         width: width,
                      //         height: height *
                      //             waveController.containerHeightAnimation.value,
                      //         decoration: BoxDecoration(
                      //           gradient: LinearGradient(
                      //             begin: Alignment.topCenter,
                      //             end: Alignment.bottomCenter,
                      //             colors: [
                      //               const Color(0xFF26A6FE).withOpacity(0.0),
                      //               const Color(0xFF26A6FE).withOpacity(0.0),
                      //               const Color(0xFF26A6FE).withOpacity(0.2),
                      //               const Color(0xFF26A6FE).withOpacity(0.2),
                      //               const Color(0xFF26A6FE).withOpacity(0.1),
                      //               const Color(0xFF26A6FE).withOpacity(0.1),
                      //               const Color(0xFF26A6FE).withOpacity(0.05),
                      //               const Color(0xFF26A6FE).withOpacity(0.01),
                      //             ],
                      //           ),
                      //         ),
                      //       );
                      //     },
                      //   ),
                      // ),

                      // -- Progress
                      const WaterProgressSection(),

                      // -- Record Water
                      Positioned(
                        bottom: height * 0.02,
                        left: AppSizer.horizontal20,
                        right: AppSizer.horizontal20,
                        child: const RecordWaterSection(),
                      )
                    ],
                  ),
                ),
            ],
          );
        }),
      ),
    );
  }

  Widget buildHeading(String text) {
    return MyManropeText(
      text: text,
      color: AppColor.primaryColor1,
      fontWeight: FontWeight.w900,
      fontSize: AppSizer.fontSize14,
    );
  }
}

class WaterProgressSection extends StatelessWidget {
  const WaterProgressSection({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    final controller = WaterGoalController.intance;
    return Obx(() {
      final data = controller.waterGoal.data;
      return Column(
        children: [
          SizedBox(height: height * 0.1),
          MySofiaSansText(
            text: "${Utils.mlToLiters(data?.completedGoal ?? 0)} L",
            fontSize: AppSizer.fontSize34,
            fontWeight: FontWeight.w800,
            color: const Color(0xFF009DEE),
          ),
          SizedBox(height: height * 0.01),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              MyManropeText(
                text: "${controller.waterGoal.data?.percentage}% Completed",
                color: AppColor.bodyTextColor.withOpacity(0.5),
                height: width * 0.004,
                fontWeight: FontWeight.w600,
                fontSize: AppSizer.fontSize13,
              ),
              SizedBox(width: width * 0.02),
              MyManropeText(
                text: "Goal: ${Utils.mlToLiters(data?.totalGoal ?? 0)}L",
                color: AppColor.bodyTextColor,
                height: width * 0.004,
                fontWeight: FontWeight.w800,
                fontSize: AppSizer.fontSize13,
              ),
            ],
          ),
        ],
      );
    });
  }
}

class RecordWaterSection extends StatelessWidget {
  const RecordWaterSection({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    final controller = WaterGoalController.intance;
    final waveController = WaveController.instance;
    return Obx(
      () {
        final isSelected = controller.selectedIndex.value;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            MyManropeText(
              text: "Select Glass Size",
              color: AppColor.primaryColor1,
              fontWeight: FontWeight.w900,
              fontSize: AppSizer.fontSize14,
            ),
            SizedBox(
              height: height * 0.1,
              child: ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                scrollDirection: Axis.horizontal,
                itemCount: controller.waterGlassSize.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: EdgeInsets.only(right: width * 0.035),
                    child: WaterIntakeCircle(
                      onTap: () => controller.updateSelectedIndex(index),
                      waterAmount: controller.waterGlassSize[index],
                      isSelected: isSelected == index,
                    ),
                  );
                },
              ),
            ),
            SizedBox(height: height * 0.02),
            Align(
              alignment: Alignment.center,
              child: InkWell(
                onTap: () => controller.recordWater(context),
                child: controller.isRecordingWater
                    ? SizedBox(
                        height: height * 0.054,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            SizedBox(
                              width: width * 0.05,
                              height: width * 0.05,
                              child: const CircularProgressIndicator(
                                color: AppColor.primaryColor1,
                                strokeWidth: 3,
                              ),
                            ),
                            SizedBox(width: width * 0.04),
                            MyManropeText(
                              text: "Recording Water...",
                              fontSize: AppSizer.fontSize10,
                              color: AppColor.primaryColor1,
                            )
                          ],
                        ),
                      )
                    : Container(
                        width: width * 0.4,
                        height: height * 0.054,
                        padding: EdgeInsets.symmetric(
                          horizontal: AppSizer.horizontal20,
                          vertical: AppSizer.vertical5,
                        ),
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: isSelected != -1
                                ? AppColor.primaryColor1
                                : AppColor.primaryColor1.withOpacity(0.4),
                          ),
                          borderRadius: BorderRadius.circular(8),
                          color: isSelected != -1
                              ? AppColor.cardBackGroundBlueColor
                              : null,
                        ),
                        child: Center(
                          child: MyManropeText(
                            text: "Record Water",
                            color: isSelected != -1
                                ? AppColor.primaryColor1
                                : AppColor.primaryColor1.withOpacity(0.4),
                            fontWeight: FontWeight.w800,
                            fontSize: AppSizer.fontSize14,
                          ),
                        ),
                      ),
              ),
            ),
          ],
        );
      },
    );
  }
}

class WaterIntakeCircle extends StatelessWidget {
  final String waterAmount;
  final bool isSelected;
  final VoidCallback onTap;

  const WaterIntakeCircle({
    super.key,
    required this.waterAmount,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    final Color backgroundColor =
        isSelected ? AppColor.cardBackGroundBlueColor : Colors.white;
    final Color borderColor =
        isSelected ? AppColor.primaryColor1 : Colors.grey.withOpacity(0.5);
    final String iconPath = isSelected
        ? 'assets/fitness/fillWaterDrop.svg'
        : 'assets/fitness/fillWaterDrop.svg';

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: width * 0.12, // Diameter of the circle
        height: width * 0.12, // Diameter of the circle
        decoration: BoxDecoration(
          color: backgroundColor,
          shape: BoxShape.circle,
          border: Border.all(
            color: borderColor, // Conditional border color
            width: 1.3, // Border width
          ),
        ),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset(
              iconPath,
              height: width * 0.05,
              width: width * 0.05,
              fit: BoxFit.contain,
            ),
            SizedBox(height: width * 0.006),
            MyManropeText(
              text: "$waterAmount ml",
              fontSize: width * 0.02,
            ),
          ],
        ),
      ),
    );
  }
}
