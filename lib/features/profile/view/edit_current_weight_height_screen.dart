import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

import 'package:desa/features/profile/controllers/update_profile_controller.dart';
import 'package:desa/utils/components/buttons/customeElevatedButton.dart';
import 'package:desa/utils/components/snackbar/app_snackbar.dart';
import 'package:desa/utils/components/text/app_text.dart';
import 'package:desa/utils/constants/app_colors.dart';
import 'package:desa/utils/resuableScreenStructure/resuable_screen_structure.dart';
import 'package:desa/widgets/rular_widget/view/rular_widget.dart';
import 'package:desa/widgets/views/togel_unit_widget.dart';

import '../../../utils/unit_convetors.dart'
    show convertHeightUnit, convertWeightUnit;

class EditCurrentWeightHeightScreen extends StatelessWidget {
  final String currentWeightUnit;
  final String currentHeightUnit;
  final String currentHeight;
  final String currentWeight;

  EditCurrentWeightHeightScreen({
    Key? key,
    required this.currentHeight,
    required this.currentWeight,
    required this.currentWeightUnit,
    required this.currentHeightUnit,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context);
    final width = media.size.width;
    final height = media.size.height;

    // Put controller with permanent flag to avoid multiple instances on rebuilds
    final controller = Get.put(UpdateProfileController(), permanent: false);

    // Initialize controller values once per build
    controller.currentHeight.value = double.tryParse(currentHeight) ?? 0.0;
    controller.currentWeight.value = double.tryParse(currentWeight) ?? 0.0;
    controller.heightUnit.value = currentHeightUnit;
    controller.weightUnit.value = currentWeightUnit;

    // Helper to recalc BMI anytime values change
    void updateBMI() {
      controller.calculatedBmi.value = controller
          .calculateBMI(
            controller.currentWeight.value,
            controller.weightUnit.value,
            controller.currentHeight.value,
            controller.heightUnit.value,
          )
          .toStringAsFixed(2);
    }

    // Widget for height input and toggle
    Widget heightSection() => Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Obx(() => RulerPickerWidget(
                  backgroundColor: Colors.transparent,
                  backgroundColor2: AppColor.appBackgroundColor,
                  label: "Height",
                  currentValue: controller.currentHeight,
                  ranges: controller.heightRanges,
                  onValueChanged: (newValue) {
                    controller.currentHeight.value = double.parse(newValue.toStringAsFixed(2));
                    updateBMI();
                  },
                  unit: controller.heightUnit.value,
                  minValue: 0.0,
                  maxValue: 300.0,
                )),
            Center(
              child: ToggleWidget(
                unit1: 'cm',
                unit2: 'ft',
                onChanged: (value) {
                  if (value == controller.heightUnit.value) return;
                  controller.currentHeight.value = convertHeightUnit(
                      controller.heightUnit.value,
                      controller.currentHeight.value);
                  print(controller.currentHeight.value);
                  print("_____555");
                  controller.heightUnit.value = value;
                  updateBMI();
                },
              ),
            ),
          ],
        );

    // Widget for weight input and toggle
    Widget weightSection() => Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: width * 0.05),
              child: MyManropeText(
                text: "Current  Weight",
                fontSize: width * 0.035,
              ),
            ),
            SizedBox(height: height * 0.01),
            Obx(() => RulerPickerWidget(
                  backgroundColor: Colors.transparent,
                  backgroundColor2: AppColor.appBackgroundColor,
                  label: "Weight",
                  currentValue: controller.currentWeight,
                  ranges: controller.weightRanges,
                  onValueChanged: (newValue) {
                    controller.currentWeight.value =
                        double.parse(newValue.toStringAsFixed(2));
                    updateBMI();
                  },
                  unit: controller.weightUnit.value,
                  minValue: 0.0,
                  maxValue: 300.0,
                )),
            Center(
              child: ToggleWidget(
                unit1: 'kg',
                unit2: 'lbs',
                onChanged: (value) {
                  if (value == controller.weightUnit.value) return;
                  controller.currentWeight.value = convertWeightUnit(
                      controller.weightUnit.value,
                      controller.currentWeight.value);
                  controller.weightUnit.value = value;
                  updateBMI();
                },
              ),
            ),
          ],
        );

    // Widget to show BMI result
    Widget bmiResult() => Container(
          height: height * 0.08,
          width: width * 0.915,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(width * 0.025),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              MyManropeText(
                text: "Based on your height and weight, your",
                color: AppColor.greyTextColor,
                fontSize: width * 0.035,
                fontWeight: FontWeight.w600,
              ),
              SizedBox(height: height * 0.005),
              Obx(() => MyManropeText(
                    text: "BMI : ${controller.calculatedBmi.value}",
                    color: AppColor.primaryColor2,
                    fontSize: width * 0.036,
                    fontWeight: FontWeight.w800,
                  )),
            ],
          ),
        );

    return Stack(
      children: [
        ReusableScreenStructure(
          title: 'My Height & Weight',
          description:
              'Keep your current height and weight up to date to track your progress accurately.',
          horizontalPadding: 0,
          bodyContent: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              heightSection(),
              SizedBox(height: height * 0.025),
              weightSection(),
              SizedBox(height: height * 0.015),
              Center(child: bmiResult()),
              SizedBox(height: height * 0.02),
              Align(
                alignment: Alignment.bottomCenter,
                child: CustomeButton(
                  text: "Next",
                  onPressed: () {
                    if (controller.currentHeight.value == 0.0 ||
                        controller.currentWeight.value == 0.0) {
                      AppSnackBar.showToast(
                          message: "Current height and weight can't be empty");
                      return;
                    }
                    controller.updateCurrentWeightAndHeight(context);
                  },
                  horizontalPadding: width * 0.425,
                ),
              ),
              SizedBox(height: height * 0.025),
            ],
          ),
        ),
        Obx(() {
          if (controller.isUpdateLoading.value) {
            return Positioned.fill(
              child: Container(
                color: Colors.black.withOpacity(0.4),
                child: const Center(
                  child:
                      CircularProgressIndicator(color: AppColor.primaryColor1),
                ),
              ),
            );
          }
          return const SizedBox.shrink();
        }),
      ],
    );
  }
}

// import 'package:desa/features/authentication/signUp/controller/sign_up_controller.dart';
// import 'package:desa/features/profile/controllers/update_profile_controller.dart';
// import 'package:desa/utils/components/buttons/customeElevatedButton.dart';
// import 'package:desa/utils/components/snackbar/app_snackbar.dart';
// import 'package:desa/utils/components/text/app_text.dart';
// import 'package:desa/utils/constants/app_colors.dart';
// import 'package:desa/utils/resuableScreenStructure/resuable_screen_structure.dart';
// import 'package:desa/utils/routes/app_pages.dart';
// import 'package:desa/widgets/rular_widget/view/rular_widget.dart';
// import 'package:desa/widgets/views/togel_unit_widget.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:go_router/go_router.dart';
//
// import '../../../utils/unit_convetors.dart'
//     show convertHeightUnit, convertWeightUnit;
//
// class EditCurrentWeightHeightScreen extends StatelessWidget {
//   EditCurrentWeightHeightScreen(
//       {super.key,
//       required this.currentHeight,
//       required this.currentWeight,
//       required this.currentWeightUnit,
//       required this.currentHeightUnit});
//
//   String currentWeightUnit;
//
//   String currentHeightUnit;
//
//   String currentHeight;
//   String currentWeight;
//
//   @override
//   Widget build(BuildContext context) {
//     final media = MediaQuery.of(context);
//     final width = media.size.width;
//     final height = media.size.height;
//     final controller = Get.put(UpdateProfileController());
//
//     controller.currentHeight.value = double.parse(currentHeight);
//     controller.currentWeight.value = double.parse(currentWeight);
//     controller.heightUnit.value = currentHeightUnit;
//     controller.weightUnit.value = currentWeightUnit;
//     return Stack(
//       children: [
//         ReusableScreenStructure(
//           title: 'Help & Support',
//           description:
//               'Find answers, get support, and learn how to make the most of the app.',
//           horizontalPadding: 0,
//           bodyContent: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               Obx(() {
//                 return RulerPickerWidget(
//                   backgroundColor: Colors.transparent,
//                   backgroundColor2: AppColor.appBackgroundColor,
//                   label: "Height",
//                   currentValue: controller.currentHeight,
//                   ranges: controller.heightRanges,
//                   onValueChanged: (double newValue) {
//                     controller.currentHeight.value = double.parse(newValue
//                         .toStringAsFixed(2)); // Update the RxDouble value
//                     print(controller.currentHeight.value);
//                     controller.calculatedBmi.value = controller
//                         .calculateBMI(
//                         controller.currentWeight.value,
//                         controller.weightUnit.value,
//                         controller.currentHeight.value,
//                         controller.heightUnit.value)
//                         .toString();
//                   },
//                   unit: controller.heightUnit.value,
//                   minValue: 0.0,
//                   maxValue: 300.0,
//                 );
//               }),
//               Center(
//                 child: ToggleWidget(
//                   unit1: 'cm',
//                   unit2: 'ft',
//                   onChanged: (value) {
//                     if (value == controller.heightUnit.value) {
//                       return;
//                     }
//                     controller.currentHeight.value = convertHeightUnit(
//                         controller.heightUnit.value,
//                         controller.currentHeight.value);
//
//                     controller.heightUnit.value = value;
//                     controller.calculatedBmi.value = controller
//                         .calculateBMI(
//                         controller.currentWeight.value,
//                         controller.weightUnit.value,
//                         controller.currentHeight.value,
//                         controller.heightUnit.value)
//                         .toString();
//                   },
//                 ),
//               ),
//               SizedBox(
//                 height: height * 0.025,
//               ),
//               Padding(
//                 padding: EdgeInsets.symmetric(horizontal: width * 0.05),
//                 child: MyManropeText(
//                   text: "What’s your current weight?",
//                   fontSize: width * 0.035,
//                 ),
//               ),
//               SizedBox(
//                 height: height * 0.01,
//               ),
//               Obx(() {
//                 return RulerPickerWidget(
//                   backgroundColor: Colors.transparent,
//                   backgroundColor2: AppColor.appBackgroundColor,
//                   label: "Weight",
//                   currentValue: controller.currentWeight,
//                   ranges: controller.weightRanges,
//                   onValueChanged: (double newValue) {
//                     print("New Value: $newValue");
//                     controller.currentWeight.value = double.parse(newValue
//                         .toStringAsFixed(2)); // Update the RxDouble value
//                     controller.calculatedBmi.value = controller
//                         .calculateBMI(
//                         controller.currentWeight.value,
//                         controller.weightUnit.value,
//                         controller.currentHeight.value,
//                         controller.heightUnit.value)
//                         .toString();
//                   },
//                   unit: controller.weightUnit.value,
//                   minValue: 0.0,
//                   maxValue: 300.0,
//                 );
//               }),
//               Center(
//                 child: ToggleWidget(
//                   unit1: 'kg',
//                   unit2: 'lbs',
//                   onChanged: (value) {
//                     if (value == controller.weightUnit.value) {
//                       return;
//                     }
//                     controller.currentWeight.value = convertWeightUnit(
//                         controller.weightUnit.value,
//                         controller.currentWeight.value);
//                     controller.weightUnit.value = value;
//                     controller.calculatedBmi.value = controller
//                         .calculateBMI(
//                         controller.currentWeight.value,
//                         controller.weightUnit.value,
//                         controller.currentHeight.value,
//                         controller.heightUnit.value)
//                         .toString();
//                   },
//                 ),
//               ),
//               SizedBox(
//                 height: height * 0.01,
//               ),
//               Column(
//                 mainAxisAlignment: MainAxisAlignment.end,
//                 children: [
//                   Container(
//                     height: height * 0.08,
//                     width: width * 0.915,
//                     decoration: BoxDecoration(
//                         color: Colors.white,
//                         borderRadius: BorderRadius.circular(width * 0.025)),
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.center,
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       children: [
//                         MyManropeText(
//                           text: "Based on your height and weight, your ",
//                           color: AppColor.greyTextColor,
//                           fontSize: width * 0.035,
//                           fontWeight: FontWeight.w600,
//                         ),
//                         SizedBox(
//                           height: height * 0.005,
//                         ),
//                         Obx(() {
//                           return MyManropeText(
//                             text: "BMI : ${controller.calculatedBmi.value}",
//                             color: AppColor.primaryColor2,
//                             fontSize: width * 0.036,
//                             fontWeight: FontWeight.w800,
//                           );
//                         }),
//                       ],
//                     ),
//                   ),
//                   SizedBox(
//                     height: height * 0.02,
//                   ),
//                   Align(
//                     alignment: Alignment.bottomCenter,
//                     child: CustomeButton(
//                       text: "Next",
//                       onPressed: () {
//                         if (controller.currentHeight.value == 0.0 ||
//                             controller.currentWeight.value == 0.0) {
//                           AppSnackBar.showToast(
//                               message:
//                               "Current height and weight can't be empty");
//                         } else {
//                           print(controller.currentHeight.value);
//                           print(controller.currentWeight.value);
//                           print(controller.heightUnit.value);
//                           print(controller.weightUnit.value);
//                           controller.updateCurrentWeightAndHeight(context);
//                           // controller.signUp();
//                         }
//                       },
//                       horizontalPadding: width * 0.425,
//                     ),
//                   ),
//                   SizedBox(
//                     height: height * 0.025,
//                   )
//                 ],
//               ),
//             ],
//           )
//         ),
//         Obx(() {
//           if (controller.isUpdateLoading.value) {
//             return Positioned.fill(
//                 child: Container(
//               color: Colors.black.withAlpha(100),
//               child: const Center(
//                   child: CircularProgressIndicator(
//                 color: AppColor.primaryColor1,
//               )),
//             ));
//           } else {
//             return Container();
//           }
//         }),
//       ],
//     );
//   }
// }
