import 'package:desa/features/authentication/signUp/controller/sign_up_controller.dart';
import 'package:desa/utils/components/buttons/customeElevatedButton.dart';
import 'package:desa/utils/components/snackbar/app_snackbar.dart';
import 'package:desa/utils/components/text/app_text.dart';
import 'package:desa/utils/constants/app_colors.dart';
import 'package:desa/utils/helper/flutter_ruler_picker.dart';
import 'package:desa/utils/routes/app_pages.dart';
import 'package:desa/widgets/rular_widget/view/rular_widget.dart';
import 'package:desa/widgets/views/togel_unit_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

import '../../../../utils/unit_convetors.dart'
    show convertHeightUnit, convertWeightUnit;
class HeightAndWeightScreen extends StatelessWidget {
  const HeightAndWeightScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context);
    final width = media.size.width;
    final height = media.size.height;
    final SignUpController controller = Get.find<SignUpController>();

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
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: width * 0.05),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                MyManropeText(
                  text: "What’s your height?",
                  fontSize: width * 0.05,
                ),
                MyManropeText(
                  text: "(This helps us calculate your BMI & personalise your program.)",
                  fontSize: width * 0.03,
                  fontWeight: FontWeight.w600,
                ),
              ],
            ),
          ),
          SizedBox(
            height: height * 0.02,
          ),
          Obx(() {
            return RulerPickerWidget(
              label: "Height",
              currentValue: controller.currentHeight,
              ranges: controller.heightRanges,
              onValueChanged: (double newValue) {
                controller.currentHeight.value = double.parse(newValue.toStringAsFixed(1));
                print("!!!!!!!WW");
                print(newValue.toStringAsFixed(1));
                controller.calculatedBmi.value = controller.calculateBMI(
                    controller.currentWeight.value,
                    controller.weightUnit.value,
                    controller.currentHeight.value,
                    controller.heightUnit.value
                ).toString();
              },
              unit: controller.heightUnit.value,
              minValue: 0.0,
              maxValue: controller.heightUnit.value == 'cm' ? 336.0 : 11.0, // Dynamically set max value
            );
          }),
          Center(
            child: ToggleWidget(
              unit1: 'cm',
              unit2: 'ft',
              onChanged: (value) {
                if (value == controller.heightUnit.value) {
                  return;
                }
                controller.currentHeight.value = convertHeightUnit(
                    controller.heightUnit.value,
                    controller.currentHeight.value);

                controller.heightUnit.value = value;

                // Update the height ranges dynamically based on selected unit
                if (value == 'cm') {
                  // Set the range for cm
                  controller.heightRanges.value = [
                    const RulerRange(begin: 0, end: 336, scale: 0.1),
                  ];
                } else if (value == 'ft') {
                  // Set the range for feet
                  controller.heightRanges.value = [
                    const RulerRange(begin: 0, end: 11, scale: 0.1),
                  ];
                }

                controller.calculatedBmi.value = controller.calculateBMI(
                    controller.currentWeight.value,
                    controller.weightUnit.value,
                    controller.currentHeight.value,
                    controller.heightUnit.value
                ).toString();
              },
            ),
          ),
          SizedBox(
            height: height * 0.025,
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: width * 0.05),
            child: MyManropeText(
              text: "What’s your current weight?",
              fontSize: width * 0.05,
            ),
          ),
          SizedBox(
            height: height * 0.01,
          ),
          Obx(() {
            return RulerPickerWidget(
              label: "Weight",
              currentValue: controller.currentWeight,
              ranges: controller.weightRanges,
              onValueChanged: (double newValue) {
                print("New Value: $newValue");
                controller.currentWeight.value = double.parse(newValue.toStringAsFixed(2));
                controller.calculatedBmi.value = controller.calculateBMI(
                    controller.currentWeight.value,
                    controller.weightUnit.value,
                    controller.currentHeight.value,
                    controller.heightUnit.value
                ).toString();
              },
              unit: controller.weightUnit.value,
              minValue: 0.0,
              maxValue: 300.0,
            );
          }),
          Center(
            child: ToggleWidget(
              unit1: 'kg',
              unit2: 'lbs',
              onChanged: (value) {
                if (value == controller.weightUnit.value) {
                  return;
                }
                controller.currentWeight.value = convertWeightUnit(
                    controller.weightUnit.value,
                    controller.currentWeight.value);

                controller.weightUnit.value = value;
                controller.calculatedBmi.value = controller.calculateBMI(
                    controller.currentWeight.value,
                    controller.weightUnit.value,
                    controller.currentHeight.value,
                    controller.heightUnit.value
                ).toString();
              },
            ),
          ),
          SizedBox(
            height: height * 0.01,
          ),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Container(
                  height: height * 0.08,
                  width: width * 0.915,
                  decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(width * 0.025)),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      MyManropeText(
                        text: "Based on your height and weight, your ",
                        color: AppColor.greyTextColor,
                        fontSize: width * 0.035,
                        fontWeight: FontWeight.w600,
                      ),
                      SizedBox(
                        height: height * 0.005,
                      ),
                      Obx(() {
                        return MyManropeText(
                          text: "BMI : ${controller.calculatedBmi.value}",
                          color: AppColor.primaryColor2,
                          fontSize: width * 0.036,
                          fontWeight: FontWeight.w800,
                        );
                      }),
                    ],
                  ),
                ),
                SizedBox(
                  height: height * 0.02,
                ),
                Align(
                  alignment: Alignment.bottomCenter,
                  child: CustomeButton(
                    text: "Next",
                    onPressed: () {
                      if (controller.currentHeight.value == 0.0 || controller.currentWeight.value == 0.0) {
                        AppSnackBar.showToast(message: "Current height and weight can't be empty");
                      } else {
                        print(controller.currentHeight.value);
                        print(controller.currentWeight.value);
                        print(controller.heightUnit.value);
                        print(controller.weightUnit.value);
                        context.push(AppRoutes.TARGETED_WEIGHT_SCREEN);
                      }
                    },
                    horizontalPadding: width * 0.425,
                  ),
                ),
                SizedBox(
                  height: height * 0.025,
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// class HeightAndWeightScreen extends StatelessWidget {
//   const HeightAndWeightScreen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     final media = MediaQuery.of(context);
//     final width = media.size.width;
//     final height = media.size.height;
//     final SignUpController controller = Get.find<SignUpController>();
//     return Scaffold(
//       backgroundColor: AppColor.cardBackGroundBlueColor,
//       appBar: AppBar(
//         backgroundColor: AppColor.cardBackGroundBlueColor,
//         leading: IconButton(
//           onPressed: () {
//             Navigator.pop(context);
//           },
//           icon: Icon(
//             Icons.arrow_back_ios,
//             color: AppColor.primaryColor1,
//             size: width * 0.05,
//           ),
//         ),
//       ),
//       body: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           Padding(
//             padding: EdgeInsets.symmetric(horizontal: width * 0.05),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 MyManropeText(
//                   text: "What’s your height?",
//                   fontSize: width * 0.05,
//                 ),
//                 MyManropeText(
//                   text:
//                       "(This helps us calculate your BMI & personalise your program.)",
//                   fontSize: width * 0.03,
//                   fontWeight: FontWeight.w600,
//                 ),
//               ],
//             ),
//           ),
//           SizedBox(
//             height: height * 0.02,
//           ),
//           Obx(() {
//             print("!!!!!!!");
//             return RulerPickerWidget(
//               label: "Height",
//               currentValue: controller.currentHeight,
//               ranges: controller.heightRanges,
//               onValueChanged: (double newValue) {
//
//                 controller.currentHeight.value = double.parse(
//                     newValue.toStringAsFixed(1)); // Update the RxDouble value
//                 print("!!!!!!!WW");
//                 print(newValue.toStringAsFixed(1));
//                 controller.calculatedBmi.value = controller
//                     .calculateBMI(
//                         controller.currentWeight.value,
//                         controller.weightUnit.value,
//                         controller.currentHeight.value,
//                         controller.heightUnit.value)
//                     .toString();
//               },
//               unit: controller.heightUnit.value,
//               minValue: 0.0,
//               maxValue: controller.heightUnit.value == 'cm' ? 300.0 : 11.0, // Dynamically set max value
//             );
//           }),
//           Center(
//             child: ToggleWidget(
//               unit1: 'cm',
//               unit2: 'ft',
//               onChanged: (value) {
//
//                 if(value == controller.heightUnit.value){
//                   return;
//                 }
//                 controller.currentHeight.value = convertHeightUnit(
//                     controller.heightUnit.value,
//                     controller.currentHeight.value);
//
//                 controller.heightUnit.value = value;
//
//
//                 if (value == 'cm') {
//                   // Set the range for cm
//                   controller.heightRanges.value = [
//                     const RulerRange(begin: 0, end: 300, scale: 0.1),
//                   ];
//                 } else if (value == 'ft') {
//                   // Set the range for feet
//                   controller.heightRanges.value = [
//                     const RulerRange(begin: 0, end: 11, scale: 0.1),
//                   ];
//                 }
//
//                 controller.calculatedBmi.value = controller
//                     .calculateBMI(
//                         controller.currentWeight.value,
//                         controller.weightUnit.value,
//                         controller.currentHeight.value,
//                         controller.heightUnit.value)
//                     .toString();
//               },
//             ),
//           ),
//           SizedBox(
//             height: height * 0.025,
//           ),
//           Padding(
//             padding: EdgeInsets.symmetric(horizontal: width * 0.05),
//             child: MyManropeText(
//               text: "What’s your current weight?",
//               fontSize: width * 0.05,
//             ),
//           ),
//           SizedBox(
//             height: height * 0.01,
//           ),
//           Obx(() {
//             return RulerPickerWidget(
//               label: "Weight",
//               currentValue: controller.currentWeight,
//               ranges: controller.weightRanges,
//               onValueChanged: (double newValue) {
//                 print("New Value: $newValue");
//                 controller.currentWeight.value = double.parse(
//                     newValue.toStringAsFixed(2)); // Update the RxDouble value
//                 controller.calculatedBmi.value = controller
//                     .calculateBMI(
//                         controller.currentWeight.value,
//                         controller.weightUnit.value,
//                         controller.currentHeight.value,
//                         controller.heightUnit.value)
//                     .toString();
//               },
//               unit: controller.weightUnit.value,
//               minValue: 0.0,
//               maxValue: 300.0,
//             );
//           }),
//           Center(
//             child: ToggleWidget(
//               unit1: 'kg',
//               unit2: 'lbs',
//               onChanged: (value) {
//                 if (value == controller.weightUnit.value) {
//                   return;
//                 }
//
//                 controller.currentWeight.value = convertWeightUnit(controller.weightUnit.value, controller.currentWeight.value);
//
//                 controller.weightUnit.value = value;
//                 controller.calculatedBmi.value = controller
//                     .calculateBMI(
//                         controller.currentWeight.value,
//                         controller.weightUnit.value,
//                         controller.currentHeight.value,
//                         controller.heightUnit.value)
//                     .toString();
//               },
//             ),
//           ),
//           SizedBox(
//             height: height * 0.01,
//           ),
//           Expanded(
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.end,
//               children: [
//                 Container(
//                   height: height * 0.08,
//                   width: width * 0.915,
//                   decoration: BoxDecoration(
//                       color: Colors.white,
//                       borderRadius: BorderRadius.circular(width * 0.025)),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.center,
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     children: [
//                       MyManropeText(
//                         text: "Based on your height and weight, your ",
//                         color: AppColor.greyTextColor,
//                         fontSize: width * 0.035,
//                         fontWeight: FontWeight.w600,
//                       ),
//                       SizedBox(
//                         height: height * 0.005,
//                       ),
//                       Obx(() {
//                         return MyManropeText(
//                           text: "BMI : ${controller.calculatedBmi.value}",
//                           color: AppColor.primaryColor2,
//                           fontSize: width * 0.036,
//                           fontWeight: FontWeight.w800,
//                         );
//                       }),
//                     ],
//                   ),
//                 ),
//                 SizedBox(
//                   height: height * 0.02,
//                 ),
//                 Align(
//                   alignment: Alignment.bottomCenter,
//                   child: CustomeButton(
//                     text: "Next",
//                     onPressed: () {
//                       if (controller.currentHeight.value == 0.0 ||
//                           controller.currentWeight.value == 0.0) {
//                         AppSnackBar.showToast(
//                             message:
//                                 "Current height and weight can't be empty");
//                       } else {
//                         print(controller.currentHeight.value);
//                         print(controller.currentWeight.value);
//                         print(controller.heightUnit.value);
//                         print(controller.weightUnit.value);
//                         // controller.signUp();
//                         context.push(AppRoutes.TARGETED_WEIGHT_SCREEN);
//                       }
//                     },
//                     horizontalPadding: width * 0.425,
//                   ),
//                 ),
//                 SizedBox(
//                   height: height * 0.025,
//                 )
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
