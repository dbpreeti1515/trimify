import 'package:desa/features/authentication/signUp/controller/sign_up_controller.dart';
import 'package:desa/utils/components/text/app_text.dart';
import 'package:desa/utils/constants/app_colors.dart';
import 'package:desa/utils/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

class IdealWeightQuestionScreen extends StatelessWidget {
  IdealWeightQuestionScreen({super.key});

  final SignUpController controller = Get.find<SignUpController>();

  final List<String> weightOptions = [
    'Right now',
    'Less than 1 year ago',
    '1-3 years ago',
    'More than 3 years ago',
    'Never'
  ];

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
        padding: EdgeInsets.symmetric(horizontal: width * 0.03),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            MyManropeText(
              text: "When was the last time you had your ideal weight?",
              color: AppColor.primaryColor1,
              fontSize: width * 0.055,
            ),

            SizedBox(height: height * 0.035),

            // Weight options (Radio buttons for weight history)
            Expanded(
              child: ListView.builder(
                itemCount: weightOptions.length,
                itemBuilder: (context, index) {
                  return GestureDetector(
                    onTap: () {
                      controller.selectedWeightHistory.value =
                          weightOptions[index];

                      print(controller.selectedWeightHistory.value);
                      context.push(AppRoutes.FLUID_RESTRICTIONS_SCREEN);
                    },
                    child: Obx(() {
                      return Container(
                        height: height * 0.06,
                        margin: EdgeInsets.symmetric(vertical: height * 0.01),
                        padding:
                            EdgeInsets.symmetric(horizontal: width * 0.035),
                        decoration: BoxDecoration(
                          color: Colors.white, // Highlight selected option
                          borderRadius: BorderRadius.circular(width * 0.025),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            MyManropeText(
                              text: weightOptions[index],
                              fontSize: width * 0.037,
                              color: Colors.black,
                            ),
                            Icon(
                              controller.selectedWeightHistory.value ==
                                      weightOptions[index]
                                  ? Icons.check_circle
                                  : Icons.circle_outlined,
                              color: controller.selectedWeightHistory.value ==
                                      weightOptions[index]
                                  ? AppColor.primaryColor2
                                  : AppColor.primaryColor1,
                              size: width * 0.05,
                            ),
                          ],
                        ),
                      );
                    }),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
