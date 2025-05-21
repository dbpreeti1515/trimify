import 'package:desa/features/profile/controllers/update_profile_controller.dart';
import 'package:desa/utils/components/buttons/customeElevatedButton.dart';
import 'package:desa/utils/components/snackbar/app_snackbar.dart';
import 'package:desa/utils/constants/app_colors.dart';
import 'package:desa/utils/resuableScreenStructure/resuable_screen_structure.dart';
import 'package:desa/widgets/rular_widget/view/rular_widget.dart';
import 'package:desa/widgets/views/togel_unit_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../utils/unit_convetors.dart' show convertWeightUnit;
class UpdateTargetWeightScreen extends StatelessWidget {
  UpdateTargetWeightScreen({
    super.key,
    required String weightTargetUnit,
    required String targetWeight,
  })  : _weightTargetUnit = weightTargetUnit,
        _targetWeight = targetWeight;

  final String _weightTargetUnit;
  final String _targetWeight;

  final UpdateProfileController _controller = Get.put(UpdateProfileController());

  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context);
    final width = media.size.width;
    final height = media.size.height;

    // Initialize controller values once per build
    _initializeControllerValues();

    return Stack(
      children: [
        ReusableScreenStructure(
          title: 'Update Target Weight',
          description: 'Set your target weight and height to stay on track.',
          horizontalPadding: 0,
          bodyContent: Obx(() => Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: height * 0.03),
              RulerPickerWidget(
                backgroundColor: Colors.transparent,
                backgroundColor2: AppColor.appBackgroundColor,
                label: "Weight",
                currentValue: _controller.currentTargetWeight,
                ranges: _controller.targetWeightRanges,
                onValueChanged: (newValue) {
                  _controller.currentTargetWeight.value =
                      double.parse(newValue.toStringAsFixed(2));
                },
                unit: _controller.targetWeightUnit.value,
                minValue: 0.0,
                maxValue: 300.0,
              ),
              Center(
                child: ToggleWidget(
                  unit1: 'kg',
                  unit2: 'lbs',
                  selectedUnit1: _controller.targetWeightUnit.value,
                  onChanged: (value) {
                    if (value == _controller.targetWeightUnit.value) return;
                    _controller.currentTargetWeight.value = convertWeightUnit(
                      _controller.targetWeightUnit.value,
                      _controller.currentTargetWeight.value,
                    );
                    _controller.targetWeightUnit.value = value;
                  },
                ),
              ),
              SizedBox(height: height * 0.035),
              Align(
                alignment: Alignment.bottomCenter,
                child: CustomeButton(
                  text: "Next",
                  onPressed: () {
                    if (_controller.currentTargetWeight.value == 0.0) {
                      AppSnackBar.showToast(message: "Target weight can't be empty");
                    } else {
                      _controller.updateTargetWeight(context);
                    }
                  },
                  horizontalPadding: width * 0.41,
                ),
              ),
              SizedBox(height: height * 0.025),
            ],
          )),
        ),
        Obx(() {
          if (_controller.isUpdateLoading.value) {
            return Positioned.fill(
              child: Container(
                color: Colors.black.withAlpha(100),
                child: const Center(
                  child: CircularProgressIndicator(
                    color: AppColor.primaryColor1,
                  ),
                ),
              ),
            );
          }
          return const SizedBox.shrink();
        }),
      ],
    );
  }

  void _initializeControllerValues() {
    // Avoid resetting on every build to prevent cursor jump or state loss
    if (_controller.targetWeightUnit.value != _weightTargetUnit) {
      _controller.targetWeightUnit.value = _weightTargetUnit;
    }

    final parsedWeight = double.tryParse(_targetWeight) ?? 0.0;
    if (_controller.currentTargetWeight.value != parsedWeight) {
      _controller.currentTargetWeight.value = parsedWeight;
    }
  }
}

// class UpdateTargetWeightScreen extends StatelessWidget {
//   UpdateTargetWeightScreen({
//     super.key,
//     required this.weightTargetUnit,
//     required this.targetWeight,
//   });
//
//   String weightTargetUnit;
//   String targetWeight;
//
//   final controller = Get.put(UpdateProfileController());
//
//   @override
//   Widget build(BuildContext context) {
//     final media = MediaQuery.of(context);
//     final width = media.size.width;
//     final height = media.size.height;
//
//     controller.targetWeightUnit.value = weightTargetUnit;
//     controller.currentTargetWeight.value = double.parse(targetWeight);
//
//     return Stack(
//       children: [
//         ReusableScreenStructure(
//           title: 'Update Target Weight',
//           description: 'Set your target weight and height to stay on track.',
//           horizontalPadding: 0,
//           bodyContent: Obx(() {
//             return Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 SizedBox(
//                   height: height * 0.03,
//                 ),
//                 Obx(() {
//                   return RulerPickerWidget(
//                     backgroundColor: Colors.transparent,
//                     backgroundColor2: AppColor.appBackgroundColor,
//                     label: "Weight",
//                     currentValue: controller.currentTargetWeight,
//                     ranges: controller.targetWeightRanges,
//                     onValueChanged: (double newValue) {
//                       controller.currentTargetWeight.value = double.parse(
//                           newValue
//                               .toStringAsFixed(2)); // Update the RxDouble value
//                     },
//                     unit: controller.targetWeightUnit.value,
//                     minValue: 0.0,
//                     maxValue: 300.0,
//                   );
//                 }),
//                 Center(
//                   child: ToggleWidget(
//                     unit1: 'kg',
//                     unit2: 'lbs',
//                     selectedUnit1: controller.targetWeightUnit.value,
//                     onChanged: (value) {
//                       if (value == controller.targetWeightUnit.value) {
//                         return;
//                       }
//                       controller.currentTargetWeight.value = convertWeightUnit(
//                           controller.targetWeightUnit.value,
//                           controller.currentTargetWeight.value);
//                       controller.targetWeightUnit.value = value;
//                     },
//                   ),
//                 ),
//                 SizedBox(height: media.size.height * 0.035),
//                 Align(
//                   alignment: Alignment.bottomCenter,
//                   child: CustomeButton(
//                     text: "Next",
//                     onPressed: () {
//                       if (controller.currentTargetWeight.value == 0.0) {
//                         AppSnackBar.showToast(
//                             message: "Target weight can't be empty");
//                       } else {
//                         controller.updateTargetWeight(context);
//                       }
//                     },
//                     horizontalPadding: width * 0.41,
//                   ),
//                 ),
//                 SizedBox(
//                   height: height * 0.025,
//                 ),
//               ],
//             );
//           }),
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

// return Scaffold(
//   backgroundColor: AppColor.cardBackGroundBlueColor,
//   appBar: AppBar(
//     backgroundColor: AppColor.cardBackGroundBlueColor,
//     leading: IconButton(
//       onPressed: () {
//         Navigator.pop(context);
//       },
//       icon: Icon(
//         Icons.arrow_back_ios,
//         color: AppColor.primaryColor1,
//         size: width * 0.05,
//       ),
//     ),
//   ),
//   body:
//   Column(
//     crossAxisAlignment: CrossAxisAlignment.start,
//     children: [
//       Padding(
//         padding: EdgeInsets.symmetric(horizontal: width * 0.05),
//         child: MyManropeText(
//           text: "What’s your target weight?",
//           fontSize: width * 0.052,
//         ),
//       ),
//       SizedBox(
//         height: height * 0.03,
//       ),
//
//       Obx(() {
//         return RulerPickerWidget(
//           label: "Weight",
//           currentValue: controller.currentTargetWeight,
//           ranges: controller.targetWeightRanges,
//           onValueChanged: (double newValue) {
//             controller.currentTargetWeight.value =
//                 double.parse(newValue.toStringAsFixed(2)); // Update the RxDouble value
//           },
//           unit: controller.targetWeightUnit.value,
//           minValue: 0.0,
//           maxValue: 300.0,
//         );
//       }),
//       Center(
//         child: ToggleWidget(
//           unit1: 'kg',
//           unit2: 'lbs',
//           onChanged: (value) {
//             controller.targetWeightUnit.value = value;
//           },
//         ),
//       ),
//       // SizedBox(height: media.size.height * 0.085),
//       Expanded(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.end,
//           children: [
//             Align(
//               alignment: Alignment.bottomRight,
//               child: Image.asset(
//                 "assets/signUpAssect/targetWeight/weightScale.png",
//                 width: width * 0.7,
//               ),
//             ),
//             Align(
//               alignment: Alignment.bottomCenter,
//               child: CustomeButton(
//                 text: "Next",
//                 onPressed: () {
//                   if (controller.currentTargetWeight.value == 0.0) {
//                     AppSnackBar.showToast(
//                         message: "Target weight can't be empty");
//                   } else {
//
//
//                     context.push(AppRoutes.MEAL_GOAL_SECTION_SCREEN);
//                   }
//                 },
//                 horizontalPadding: width * 0.425,
//               ),
//             ),
//             SizedBox(
//               height: height * 0.025,
//             )
//           ],
//         ),
//       ),
//     ],
//   ),
// );
