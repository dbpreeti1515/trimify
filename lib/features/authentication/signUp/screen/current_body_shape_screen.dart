import 'package:desa/features/authentication/signUp/controller/sign_up_controller.dart';
import 'package:desa/utils/components/buttons/customeElevatedButton.dart';
import 'package:desa/utils/components/text/app_text.dart';
import 'package:desa/utils/constants/app_colors.dart';
import 'package:desa/utils/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

class CurrentBodyShapeScreen extends StatelessWidget {
  CurrentBodyShapeScreen({super.key});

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

    RxString selectedImage = images[0].obs;
    controller.selectedBodyShape = bodyShapes[0].obs;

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
            MySofiaSansText(
              text: "Body Composition & History",
              color: AppColor.primaryColor2,
              fontSize: width * 0.06,
              fontWeight: FontWeight.w800,
            ),

            SizedBox(height: height * 0.005),
            MyManropeText(
              text: "What is your current body shape?",
              color: AppColor.primaryColor1,
              fontSize: width * 0.06,
            ),

            SizedBox(height: height * 0.035),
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
                              // controller.selectBodyShape(bodyShapes[index]);
                              controller.selectedBodyShape.value = bodyShapes[index];
                              selectedImage.value =
                              images[index]; // Update selected image
                            },
                            child:  Container(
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

                                  Obx(() {
                                    print("!!!!!!!!!!!!!!!!!");
                                    return Icon(
                                      controller.selectedBodyShape.value ==
                                          bodyShapes[index]
                                          ? Icons.check_circle
                                          : Icons.circle_outlined,
                                      color:
                                      controller.selectedBodyShape.value ==
                                          bodyShapes[index]
                                          ? AppColor.primaryColor2
                                          : AppColor.primaryColor1,
                                      size: width * 0.06,
                                    );
                                  }),
                                ],
                              ),
                            )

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
                  print(controller.selectedBodyShape.value);
                  context.push(AppRoutes.DESIRED_BODY_SHAPE_SCREEN);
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
// ListView.builder(
//   itemCount: bodyShapes.length,
//   padding: EdgeInsets.zero,
//   itemBuilder: (context, index) {
//     return GestureDetector(
//       onTap: () {
//         controller.selectBodyShape(bodyShapes[
//             index]); // Update selected body shape
//         selectedImage.value = images[index];
//       },
//       child: Obx(() {
//         return Container(
//             height: height * 0.05,
//             margin: EdgeInsets.symmetric(
//                 vertical: height * 0.008),
//             padding: EdgeInsets.only(left: width * 0.04),
//             decoration: BoxDecoration(
//               color: controller.selectedBodyShape.value ==
//                       bodyShapes[index]
//                   ? Colors.blue
//                   : Colors.white,
//               // Highlight selected option
//               borderRadius:
//                   BorderRadius.circular(width * 0.025),
//               // boxShadow: [
//               //   BoxShadow(
//               //     color: Colors.grey.withOpacity(0.2),
//               //     blurRadius: 8,
//               //     spreadRadius: 4,
//               //   ),
//               // ],
//             ),
//             child: Row(
//               mainAxisAlignment:
//                   MainAxisAlignment.spaceBetween,
//               children: [
//                 Text(
//                   bodyShapes[index],
//                   style: TextStyle(
//                     fontSize: width * 0.035,
//                     fontWeight: FontWeight.bold,
//                     color: controller.selectedBodyShape
//                                 .value ==
//                             bodyShapes[index]
//                         ? Colors.white
//                         : Colors.black,
//                   ),
//                 ),
//                 Radio<String>(
//                   value: bodyShapes[index],
//                   groupValue:
//                       controller.selectedBodyShape.value,
//                   onChanged: (value) {
//                     controller.selectBodyShape(
//                         value!); // Update body shape selection
//                   },
//                 ),
//               ],
//             )
//
//             //
//             // ListTile(
//             //
//             //   title:
//             // Text(
//             //     bodyShapes[index],
//             //     style: TextStyle(
//             //       fontSize: width * 0.035,
//             //       fontWeight: FontWeight.bold,
//             //       color: controller.selectedBodyShape.value ==
//             //           bodyShapes[index]
//             //           ? Colors.white
//             //           : Colors.black,
//             //     ),
//             //   ),
//             //   trailing: Radio<String>(
//             //     value: bodyShapes[index],
//             //     groupValue: controller.selectedBodyShape.value,
//             //     onChanged: (value) {
//             //       controller.selectBodyShape(value!); // Update body shape selection
//             //     },
//             //   ),
//             // ),
//             );
//       }),
//     );
//   },
// ),
