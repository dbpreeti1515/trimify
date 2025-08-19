import 'package:desa/features/authentication/signUp/controller/sign_up_controller.dart';
import 'package:desa/utils/components/buttons/customeElevatedButton.dart';
import 'package:desa/utils/components/snackbar/app_snackbar.dart';
import 'package:desa/utils/components/text/app_text.dart';
import 'package:desa/utils/components/textfields/customeTextField.dart';
import 'package:desa/utils/constants/app_colors.dart';
import 'package:desa/utils/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

import '../../../../utils/components/buttons/how_we_make_recommendations_button.dart';

class FluidRestrictionsScreen extends StatelessWidget {
  FluidRestrictionsScreen({super.key});

  final formKey = GlobalKey<FormState>();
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
              text: "Are you on any fluid restrictions?",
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
                      controller.selectedFluidRestriction.value =
                          fluidRestrictionOptions[index];

                      if (fluidRestrictionOptions[index] == 'Yes') {
                        showFluidQuantityBottomSheet(
                            context); // 👈 call the method here
                      } else {
                        context.push(AppRoutes.ARE_YOU_VEGETARIAN_SCREEN);
                      }
                    },

                    // onTap: () {
                    //   controller.selectedFluidRestriction.value =
                    //       fluidRestrictionOptions[index];
                    //   context.push(AppRoutes.ARE_YOU_VEGETARIAN_SCREEN);
                    // },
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
                              text: fluidRestrictionOptions[index],
                              fontSize: width * 0.037,
                              color: Colors.black,
                            ),
                            Icon(
                              controller.selectedFluidRestriction.value ==
                                      fluidRestrictionOptions[index]
                                  ? Icons.check_circle
                                  : Icons.circle_outlined,
                              color:
                                  controller.selectedFluidRestriction.value ==
                                          fluidRestrictionOptions[index]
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

  void showFluidQuantityBottomSheet(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true, // Important: allows full height control
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context)
                .viewInsets
                .bottom, // Moves content above keyboard
          ),
          child: Wrap(
            children: [
              Container(
                padding: EdgeInsets.symmetric(
                    horizontal: width * 0.055, vertical: height * 0.02),
                // EdgeInsets.all(width * 0.035),
                child: Form(
                  key: formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      MySofiaSansText(
                        text: "Enter Fluid Quantity (ml)",
                        fontSize: width * 0.045,
                      ),
                      SizedBox(height: height * 0.02),
                      MyTextFeild(
                        hintText: "1000",
                        controller: controller.fluidRestrictionController,
                        keyboardType: TextInputType.number,
                        validator: "",
                      ),
                      SizedBox(height: height * 0.02),
                      CustomeButton(
                        text: "Save",
                        onPressed: () {
                          if (formKey.currentState!.validate()) {
                            // Check if the value is greater than 0
                            if (int.parse(controller.fluidRestrictionController.text) <= 0) {
                              // Show error or prevent navigation

                              AppSnackBar.showToast(message: "Value must be greater than 0");

                            } else {
                              Navigator.pop(context); // Close bottom sheet
                              context.push(AppRoutes.ARE_YOU_VEGETARIAN_SCREEN);
                            }
                          }
                        },
                        horizontalPadding: width * 0.4,
                      )

                      // CustomeButton(
                      //   text: "Save",
                      //   onPressed: () {
                      //     if (formKey.currentState!.validate()) {
                      //       Navigator.pop(context); // Close bottom sheet
                      //       context.push(AppRoutes.ARE_YOU_VEGETARIAN_SCREEN);
                      //     }
                      //   },
                      //   horizontalPadding: width * 0.4,
                      // ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
