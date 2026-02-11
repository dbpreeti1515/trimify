import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import '../controller/stepCounter_widget_controller.dart';
import 'package:desa/utils/components/text/app_text.dart';
import 'package:desa/utils/constants/app_colors.dart';
import 'package:desa/utils/constants/app_svg.dart';
import 'package:flutter_svg/svg.dart';

class StepCounterWidget extends StatelessWidget {
  StepCounterWidget({super.key});
  final StepCounterWidgetController controller =
      Get.isRegistered<StepCounterWidgetController>()
          ? Get.find<StepCounterWidgetController>() // Get existing controller
          : Get.put(StepCounterWidgetController()); // Or create a new one
  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
// controller.clearAllData();
    return Obx(() {
      if (controller.isPermissionDenied.value) {
        return Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(height: height * 0.03),
              Icon(
                Icons.directions_walk_outlined,
                size: width * 0.15,
                color: Colors.grey,
              ),
              SizedBox(height: height * 0.02),
              MyManropeText(
                text: "Permission Required",
                fontSize: width * 0.04,
                fontWeight: FontWeight.w800,
                color: Colors.black,
              ),
              SizedBox(height: height * 0.01),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: width * 0.1),
                child: MyManropeText(
                  text: Theme.of(context).platform == TargetPlatform.iOS
                      ? "To track steps, please enable access in the Health App:\n\nOpen Health App > Sharing > Apps > Omaid > Turn On All."
                      : "To track your steps accurately, please enable activity recognition permission.",
                  fontSize: width * 0.03,
                  textAlign: TextAlign.center,
                  color: AppColor.greyTextColor,
                ),
              ),
              SizedBox(height: height * 0.03),
              ElevatedButton(
                onPressed: () {
                  // For iOS, open settings might not help directly if it's HealthKit,
                  // but we can try opening settings as a fallback.
                  // Or we can try to re-request if not permanently denied.
                  controller.requestPermission(isManual: true);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  padding: EdgeInsets.symmetric(
                      horizontal: width * 0.1, vertical: height * 0.015),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: MyManropeText(
                  text: Theme.of(context).platform == TargetPlatform.iOS
                      ? "Open Settings" // Still useful to check
                      : "Enable Permission",
                  color: Colors.white,
                  fontSize: width * 0.035,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        );
      }

      // Reactive rebuild whenever steps or progress change
      final int steps = controller.steps.value;
      final int targetSteps = controller.targetSteps.value;
      final double progress = controller.progress.value;
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Right side: Refresh Button
              Obx(() {
                return AnimatedSwitcher(
                  duration: const Duration(milliseconds: 500),
                  transitionBuilder:
                      (Widget child, Animation<double> animation) {
                    final rotate = Tween(begin: 0.0, end: 1.0).animate(
                      CurvedAnimation(
                        parent: animation,
                        curve: Curves.easeInOutBack,
                      ),
                    );
                    final scale = Tween(begin: 0.5, end: 1.0).animate(
                      CurvedAnimation(
                        parent: animation,
                        curve: Curves.easeInOutBack,
                      ),
                    );
                    return RotationTransition(
                      turns: rotate,
                      child: ScaleTransition(scale: scale, child: child),
                    );
                  },
                  child: controller.isRefreshing.value
                      ? Container(
                          key: const ValueKey('loading'),
                          padding: EdgeInsets.all(width * 0.02),
                          width: width * 0.1,
                          height: width * 0.1,
                          child: const CircularProgressIndicator(
                            strokeWidth: 2,
                            valueColor:
                                AlwaysStoppedAnimation<Color>(Colors.blue),
                          ),
                        )
                      : IconButton(
                          key: const ValueKey('refresh'),
                          onPressed: () => controller.refreshSteps(),
                          icon: Icon(
                            Icons.refresh,
                            color: Colors.blue,
                            size: width * 0.07,
                          ),
                        ),
                );
              }),

              // // Left side: Status
              // Obx(() {
              //   String status = controller.activityStatus.value;
              //   return Column(
              //     crossAxisAlignment: CrossAxisAlignment.start,
              //     children: [
              //       if (status == "walking")
              //         SizedBox(
              //           height: height * 0.04,
              //           child: Lottie.asset(
              //             "assets/step_counter/walk (1).json",
              //             repeat: true,
              //           ),
              //         )
              //       else if (status == "running")
              //         SizedBox(
              //           height: height * 0.04,
              //           child: Lottie.asset(
              //             "assets/step_counter/run.json",
              //             repeat: true,
              //           ),
              //         )
              //       else
              //         Padding(
              //           padding: EdgeInsets.only(left: width * 0.02),
              //           child: SvgPicture.asset(
              //             "assets/step_counter/walk.svg",
              //             height: height * 0.03,
              //           ),
              //         ),
              //       Padding(
              //         padding: EdgeInsets.only(left: width * 0.02),
              //         child: MyManropeText(
              //           text: capitalize(status),
              //           fontSize: width * 0.025,
              //           fontWeight: FontWeight.w600,
              //         ),
              //       ),
              //     ],
              //   );
              // }),
            ],
          ),
          Padding(
            padding: EdgeInsets.only(top: height * 0.02),
            child: Center(
              child: Stack(
                alignment: Alignment.center,
                children: [
                  SizedBox(
                    width: width * 0.38,
                    height: width * 0.38,
                    child: CircularProgressIndicator(
                      value: progress, // ✅ Live progress
                      strokeWidth: width * 0.038,
                      backgroundColor: Colors.grey[300],
                      valueColor:
                          const AlwaysStoppedAnimation<Color>(Colors.blue),
                    ),
                  ),
                  Column(
                    children: [
                      SvgPicture.asset(AppSvg.shoeIcon),
                      MyManropeText(
                        text: steps.toString().replaceAllMapped(
                              RegExp(r'\B(?=(\d{3})+(?!\d))'),
                              (match) => ",",
                            ), // ✅ Format with commas (e.g., 2,123)
                        fontSize: width * 0.06,
                        color: Colors.black,
                      ),
                      MyManropeText(
                        text: "/${targetSteps.toString().replaceAllMapped(
                              RegExp(r'\B(?=(\d{3})+(?!\d))'),
                              (match) => ",",
                            )}", // ✅ Format target steps
                        color: AppColor.greyTextColor,
                        fontWeight: FontWeight.w400,
                        fontSize: width * 0.022,
                      ),
                      MyManropeText(
                        text: "Steps",
                        fontSize: width * 0.037,
                      ),
                    ],
                  )
                ],
              ),
            ),
          ),
          SizedBox(height: height * 0.035),
          Center(
            child: SizedBox(
              width: width * 0.7,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  SizedBox(
                    width: width * 0.3,
                    child: Column(
                      children: [
                        SvgPicture.asset(AppSvg.fireIcon),
                        SizedBox(height: height * 0.005),
                        MyManropeText(
                          // 🔥 Roughly estimate calories: avg 0.04 kcal per step
                          text: (steps * 0.04).toStringAsFixed(0),
                          fontSize: width * 0.06,
                          color: Colors.black,
                        ),
                        MyManropeText(
                          text: 'kcal',
                          fontSize: width * 0.045,
                          color: AppColor.greyTextColor,
                          fontWeight: FontWeight.w400,
                        )
                      ],
                    ),
                  ),
                  SizedBox(
                    height: height * 0.085,
                    child: const VerticalDivider(
                      color: AppColor.grey,
                      thickness: 1.3,
                    ),
                  ),
                  SizedBox(
                    width: width * 0.3,
                    child: Column(
                      children: [
                        SvgPicture.asset(AppSvg.locationIcon),
                        SizedBox(height: height * 0.005),
                        MyManropeText(
                          // 🚶 Roughly convert steps to km (assuming ~0.8m per step)
                          text: (steps * 0.0008).toStringAsFixed(2),
                          fontSize: width * 0.06,
                          color: Colors.black,
                        ),
                        MyManropeText(
                          text: 'Km',
                          fontSize: width * 0.045,
                          color: AppColor.greyTextColor,
                          fontWeight: FontWeight.w400,
                        )
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      );
    });
  }
}

String capitalize(String s) {
  if (s.isEmpty) return s;
  return s[0].toUpperCase() + s.substring(1);
}
