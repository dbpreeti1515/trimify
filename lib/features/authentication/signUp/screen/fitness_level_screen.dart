import 'package:desa/features/authentication/signUp/controller/sign_up_controller.dart';
import 'package:desa/utils/components/text/app_text.dart';
import 'package:desa/utils/constants/app_colors.dart';
import 'package:desa/utils/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
class FitnessLevelScreen extends StatelessWidget {
  FitnessLevelScreen({super.key});

  final SignUpController controller = Get.find<SignUpController>();

  // Using a Map to store fitness level and its corresponding description
  final Map<String, String> fitnessLevels = {
    'Beginner': "I'm new to fitness.",
    'Intermediate': "I work out a few times a week.",
    'Advanced': "I'm experienced and want to push my limits.",
  };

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
              text: "What is your current fitness level?",
              color: AppColor.primaryColor1,
              fontSize: width * 0.055,
            ),

            SizedBox(height: height * 0.035),

            Expanded(
              child: ListView.builder(
                itemCount: fitnessLevels.length,
                itemBuilder: (context, index) {
                  String key = fitnessLevels.keys.elementAt(index); // Get fitness level name
                  String value = fitnessLevels[key]!; // Get corresponding description

                  return GestureDetector(
                    onTap: () {
                      controller.selectedFitnessLevel.value = key;


                      print(controller.selectedFitnessLevel.value);
                      context.push(AppRoutes.DAILY_ACTIVITY_LEVEL_SCREEN);

                    },
                    child: Obx(() {
                      return Container(
                        height: height * 0.08,
                        margin: EdgeInsets.symmetric(vertical: height * 0.01),
                        padding: EdgeInsets.symmetric(horizontal: width * 0.035),
                        decoration: BoxDecoration(
                          color: Colors.white, // Highlight selected option
                          borderRadius: BorderRadius.circular(width * 0.025),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                MyManropeText(
                                  text: key,
                                  fontSize: width * 0.04,
                                  fontWeight: FontWeight.w700,
                                ),
                                SizedBox(
                                  width: width*0.81,
                                  child: MyManropeText(
                                    text: value,
                                    fontSize: width * 0.033,
                                    color: Colors.grey,
                                    maxLines: 1,
                                  ),
                                ),
                              ],
                            ),
                            Icon(
                              controller.selectedFitnessLevel.value == key
                                  ? Icons.check_circle
                                  : Icons.circle_outlined,
                              color: controller.selectedFitnessLevel.value == key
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

            // Next button

          ],
        ),
      ),
    );
  }
}
