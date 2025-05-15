import 'package:desa/features/authentication/signUp/controller/sign_up_controller.dart';
import 'package:desa/utils/components/buttons/customeElevatedButton.dart';
import 'package:desa/utils/components/text/app_text.dart';
import 'package:desa/utils/constants/app_colors.dart';
import 'package:desa/utils/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

class DesiredBodyShapeScreen extends StatelessWidget {
  DesiredBodyShapeScreen({super.key});

  final SignUpController controller = Get.find<SignUpController>();

  final List<String> bodyShapes = [
    'Hourglass',
    'Pear',
    'Round',
    'Skinny',
    'Toned',
  ];



  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context);
    final width = media.size.width;
    final height = media.size.height;

    String currentGender= controller.selectedGender.value;
    if(currentGender == 'Other'){
      currentGender = 'Female';
    }
    final List<String> images = [
      'assets/signUpAssect/${currentGender} shapes/Property 1=Hourglass.png',
      'assets/signUpAssect/${currentGender} shapes/Property 1=Pear.png',
      'assets/signUpAssect/${currentGender} shapes/Property 1=Round.png',
      'assets/signUpAssect/${currentGender} shapes/Property 1=Skinny.png',
      'assets/signUpAssect/${currentGender} shapes/Property 1=Toned.png',
    ];

    controller.selectedDesiredBodyShape = bodyShapes[0].obs;


    RxString selectedImage = images[0].obs;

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
              text: "What is your desired body shape?",
              color: AppColor.primaryColor1,
              fontSize: width * 0.06,
            ),

            SizedBox(height: height * 0.075),
            // Image of the character
            Expanded(
              child: Stack(
                children: [
                  Align(
                    alignment: Alignment.bottomLeft,
                    child: Stack(
                      children: [
                        Align(
                          alignment: Alignment.bottomLeft,
                          child: Image.asset(
                            "assets/signUpAssect/Female shapes/Stage.png",
                            width: width * 0.75,
                          ),
                        ),
                        Align(
                          alignment: Alignment.centerLeft,
                          child: Container(
                            padding: EdgeInsets.only(
                                bottom: height * 0.03, left: width * 0.03),
                            child: Obx(() {
                              return Image.asset(
                                selectedImage.value,
                                width: width * 0.53,
                              );
                            }),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Align(
                    alignment: Alignment.centerRight,
                    child: SizedBox(
                      width: width * 0.4,
                      height: height * 0.35,
                      child: ListView.builder(
                        itemCount: bodyShapes.length,
                        physics: const NeverScrollableScrollPhysics(),
                        itemBuilder: (context, index) {
                          return GestureDetector(
                            onTap: () {
                              controller.selectedDesiredBodyShape.value = bodyShapes[index];
                              // controller.selectBodyShape(bodyShapes[index]);
                              selectedImage.value =
                              images[index]; // Update selected image

                            },
                            child: Obx(() {
                              return Container(
                                height: height * 0.054,
                                margin: EdgeInsets.symmetric(
                                    vertical: height * 0.008),
                                padding: EdgeInsets.symmetric(
                                    horizontal: width * 0.035),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius:
                                  BorderRadius.circular(width * 0.025),
                                ),
                                child: Row(
                                  mainAxisAlignment:
                                  MainAxisAlignment.spaceBetween,
                                  children: [
                                    MyManropeText(
                                      text: bodyShapes[index],
                                      fontSize: width * 0.041,
                                      fontWeight: FontWeight.w700,
                                    ),
                                    Icon(
                                      controller.selectedDesiredBodyShape.value ==
                                          bodyShapes[index]
                                          ? Icons.check_circle
                                          : Icons.circle_outlined,
                                      color:
                                      controller.selectedDesiredBodyShape.value ==
                                          bodyShapes[index]
                                          ? AppColor.primaryColor2
                                          : AppColor.primaryColor1,
                                      size: width * 0.06,
                                    ),
                                  ],
                                ),
                              );
                            }),
                          );
                        },
                      ),
                    ),
                  ),
                ],
              ),
            ),
            // Body shape options (Radio buttons for body shape)
            // Next button
            SizedBox(
              height: height * 0.03,
            ),
            Align(
              alignment: Alignment.bottomCenter,
              child: CustomeButton(
                text: "Next",
                onPressed: () {
                  print(controller.selectedDesiredBodyShape.value);
                  context.push(AppRoutes.IDEAL_WEIGHT_QUESTION_SCREEN);
                },
                horizontalPadding: width * 0.425,
              ),
            ),
            SizedBox(
              height: height * 0.03,
            ),
          ],
        ),
      ),
    );
  }
}