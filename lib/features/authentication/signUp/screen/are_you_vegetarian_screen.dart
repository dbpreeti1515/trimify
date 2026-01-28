import 'package:desa/features/authentication/signUp/controller/sign_up_controller.dart';
import 'package:desa/utils/components/text/app_text.dart';
import 'package:desa/utils/constants/app_colors.dart';
import 'package:desa/utils/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

import '../../../../utils/components/buttons/how_we_make_recommendations_button.dart';
  class AreYouVegetarianScreen extends StatelessWidget {
     AreYouVegetarianScreen({super.key});

    final SignUpController controller = Get.find<SignUpController>();

    final List<String> fluidRestrictionOptions = [
      'Yes',
      'No',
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
                text: "Are you vegetarian?",
                color: AppColor.primaryColor1,
                fontSize: width * 0.055,
              ),

              SizedBox(height: height * 0.035),

              Expanded(
                child: ListView.builder(
                  itemCount: fluidRestrictionOptions.length,
                  itemBuilder: (context, index) {
                    return GestureDetector(
                      onTap: () {
                        controller.selectedVegetarian.value = fluidRestrictionOptions[index];
                        context.push(AppRoutes.FITNESS_LEVEL_SCREEN);

                      },
                      child: Obx(() {
                        return Container(
                          height: height * 0.06,
                          margin: EdgeInsets.symmetric(vertical: height * 0.01),
                          padding: EdgeInsets.symmetric(horizontal: width * 0.035),
                          decoration: BoxDecoration(
                            color: Colors.white, // Highlight selected option
                            borderRadius: BorderRadius.circular(width * 0.025),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              MyManropeText(
                                text: fluidRestrictionOptions[index],
                                fontSize: width * 0.037,
                                color:  Colors.black,
                              ),
                              Icon(
                                controller.selectedVegetarian.value == fluidRestrictionOptions[index]
                                    ? Icons.check_circle
                                    : Icons.circle_outlined,
                                color: controller.selectedVegetarian.value == fluidRestrictionOptions[index]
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
              const RecommendationsButton(),


              SizedBox(height: height * 0.045),

              // Next button

            ],
          ),
        ),
      );
    }
  }
