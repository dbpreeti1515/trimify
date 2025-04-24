import 'package:desa/features/authentication/signUp/controller/sign_up_controller.dart';
import 'package:desa/utils/components/buttons/customeElevatedButton.dart';
import 'package:desa/utils/components/text/app_text.dart';
import 'package:desa/utils/constants/app_colors.dart';
import 'package:desa/utils/routes/app_pages.dart';
import 'package:desa/widgets/rular_widget/view/rular_widget.dart';
import 'package:desa/widgets/views/togel_unit_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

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
          Obx(() {
            return RulerPickerWidget(
              label: "Weight",
              currentValue: controller.currentTargetWeight,
              ranges: controller.targetWeightRanges,
              onValueChanged: (double newValue) {
                controller.currentTargetWeight.value =
                    newValue; // Update the RxDouble value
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
                controller.targetWeightUnit.value = value;
              },
            ),
          ),
          SizedBox(height: media.size.height * 0.06),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                SizedBox(height: media.size.height * 0.1),
                Align(
                  alignment: Alignment.bottomRight,
                  child: Image.asset(
                    "assets/signUpAssect/targetWeight/weightScale.png",
                    width: width * 0.65,
                    height: height * 0.27,
                  ),
                ),
                SizedBox(height: media.size.height * 0.02),
                Align(
                  alignment: Alignment.bottomCenter,
                  child: CustomeButton(
                    text: "Next",
                    onPressed: () {

                      context.push(AppRoutes.MEAL_GOAL_SECTION_SCREEN);
                    },
                    horizontalPadding: width * 0.35,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
