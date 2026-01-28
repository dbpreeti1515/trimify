import 'package:desa/features/authentication/signUp/controller/sign_up_controller.dart';
import 'package:desa/utils/components/buttons/customeElevatedButton.dart';
import 'package:desa/utils/components/snackbar/app_snackbar.dart';
import 'package:desa/utils/components/text/app_text.dart';
import 'package:desa/utils/constants/app_colors.dart';
import 'package:desa/utils/routes/app_pages.dart';
import 'package:desa/widgets/rular_widget/view/rular_widget.dart';
import 'package:desa/widgets/views/togel_unit_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

import '../../../../utils/unit_convetors.dart' show convertWeightUnit;

class TargetWeightScreen extends StatelessWidget {
  TargetWeightScreen({super.key});

  SignUpController controller = Get.find<SignUpController>();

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
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: width * 0.05),
            child: MyManropeText(
              text: "What’s your target weight?",
              fontSize: width * 0.052,
            ),
          ),
          SizedBox(
            height: height * 0.03,
          ),

          Obx(() {
            return RulerPickerWidget(
              label: "Weight",
              currentValue: controller.currentTargetWeight,
              ranges: controller.targetWeightRanges,
              onValueChanged: (double newValue) {
                controller.currentTargetWeight.value = double.parse(
                    newValue.toStringAsFixed(2)); // Update the RxDouble value
              },
              unit: controller.targetWeightUnit.value,
              minValue: 0.0,
              maxValue: 300.0,
            );
          }),
          Center(
            child: ToggleWidget(
              unit1: 'kg',
              unit2: 'lbs',
              onChanged: (value) {
                if (value == controller.targetWeightUnit.value) {
                  return;
                }

                controller.currentTargetWeight.value = convertWeightUnit(
                    controller.targetWeightUnit.value,
                    controller.currentTargetWeight.value);
                controller.targetWeightUnit.value = value;
              },
            ),
          ),

          // SizedBox(height: media.size.height * 0.085),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Align(
                  alignment: Alignment.bottomRight,
                  child: Image.asset(
                    "assets/signUpAssect/targetWeight/weightScale.png",
                    width: width * 0.7,
                  ),
                ),
                Align(
                  alignment: Alignment.bottomCenter,
                  child: CustomeButton(
                    text: "Next",
                    onPressed: () {
                      if (controller.currentTargetWeight.value == 0.0) {
                        AppSnackBar.showToast(
                            message: "Target weight can't be empty");
                      } else {
                        context.push(AppRoutes.MEAL_GOAL_SECTION_SCREEN);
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
