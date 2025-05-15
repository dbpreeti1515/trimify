import 'package:desa/features/authentication/signUp/controller/sign_up_controller.dart';
import 'package:desa/utils/components/text/app_text.dart';
import 'package:desa/utils/constants/app_colors.dart';
import 'package:desa/utils/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

class GenderScreen extends StatelessWidget {


  final SignUpController controller = Get.find<SignUpController>();
  GenderScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context);
    final width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: AppColor.cardBackGroundBlueColor,
      appBar: AppBar(
        backgroundColor: AppColor.cardBackGroundBlueColor,
        leading: IconButton(
          onPressed: () {
            context.pop();
          },
          icon: Icon(
            Icons.arrow_back_ios,
            color: AppColor.primaryColor1,
            size: width * 0.05,
          ),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: width * 0.05),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              MySofiaSansText(
                text: "Welcome to Trimify.",
                color: AppColor.primaryColor2,
                fontSize: width * 0.052,
              ),

              SizedBox(height: media.size.height * 0.005),
              MyManropeText(
                text: "What’s your gender?",
                fontSize: width * 0.052,
              ),
              SizedBox(height: media.size.height * 0.03),
              // Female
              GenderCard(
                label: "Female",
                imagePath:
                    "assets/signUpAssect/Gender Selection/female_gender.png",
                // isSelected: controller.selectedGender.value == "Female",
                onTap: () {
                  controller.selectGender("Female");
                  context.push(AppRoutes.DATE_OF_BIRTH_SCREEN);
                },
              ),
              SizedBox(height: media.size.height * 0.01),
              // Male

              GenderCard(
                label: "Male",
                imagePath:
                    "assets/signUpAssect/Gender Selection/male_gender.png",
                // Replace with your actual male image
                // isSelected: controller.selectedGender.value == "Male",
                onTap: () {
                  controller.selectGender("Male");
                  context.push(AppRoutes.DATE_OF_BIRTH_SCREEN);
                },
              ),
              SizedBox(height: media.size.height * 0.01),
              // Other
              GenderCard(
                label: "Other",
                imagePath: null,
                // isSelected: controller.selectedGender.value == "Other",
                onTap: () {
                  controller.selectGender("Other");
                  context.push(AppRoutes.DATE_OF_BIRTH_SCREEN);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class GenderCard extends StatelessWidget {
  final String label;
  final String? imagePath;

  // final bool isSelected;
  final VoidCallback onTap;

  const GenderCard({
    super.key,
    required this.label,
    this.imagePath,
    // required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context);
    final height = media.size.height;
    final width = media.size.width;

    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
        height: height * 0.168,
        // Adjusting overall height for better flexibility
        child: Stack(
          children: [
            // Bottom container
            Align(
              alignment: Alignment.bottomCenter,
              child: Container(
                height: height * 0.117,
                padding: EdgeInsets.all(width * 0.03),
                decoration: BoxDecoration(
                  // color: isSelected ? Colors.blue[100] : Colors.white,
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(width * 0.025),
                  border: Border.all(
                    // color: isSelected ? Colors.blue : Colors.white,
                    color: Colors.white,
                    width: 2,
                  ),
                  // boxShadow: [
                  //   BoxShadow(
                  //     color: Colors.grey.shade200,
                  //     blurRadius: 6,
                  //     offset: Offset(0, 3),
                  //   ),
                  // ],
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: MyManropeText(
                        text: label,
                        fontSize: width * 0.04,
                        // color: isSelected ? Colors.blue : Colors.grey[800],
                        color: Colors.grey[800],
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            // Image positioning
            if (imagePath != null)
              Positioned(
                bottom: -height * 0.01,
                // Adjust this to -100 or any value based on your needs
                left: (width - (width * 0.05)) / 1.7,
                // Center the image horizontally
                child: SizedBox(
                  height: height * 0.18, // Height of the image
                  width: width * 0.32, // Width of the image
                  child: Image.asset(
                    imagePath!,
                    fit: BoxFit
                        .contain, // Ensure the image maintains aspect ratio
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
// class GenderCard extends StatelessWidget {
//   final String label;
//   final String? imagePath;
//   final bool isSelected;
//   final VoidCallback onTap;
//
//   const GenderCard({
//     super.key,
//     required this.label,
//     this.imagePath,
//     required this.isSelected,
//     required this.onTap,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     final media = MediaQuery.of(context);
//     final height = media.size.height;
//     return Container(
//       color: Colors.red,
//       height: height * 0.20,
//
//       child: Container(
//
//         child: Stack(
//           children: [
//             Align(
//               alignment: Alignment.bottomCenter,
//               child: Container(
//                 height: height * 0.115,
//                 padding: EdgeInsets.all(media.size.width * 0.03),
//                 decoration: BoxDecoration(
//                   color: isSelected ? Colors.blue[100] : Colors.white,
//                   borderRadius: BorderRadius.circular(15),
//                   border: Border.all(
//                     color: isSelected ? Colors.blue : Colors.grey.shade300,
//                     width: 2,
//                   ),
//                   boxShadow: [
//                     BoxShadow(
//                       color: Colors.grey.shade200,
//                       blurRadius: 6,
//                       offset: Offset(0, 3),
//                     )
//                   ],
//                 ),
//                 child: Row(
//                   children: [
//                     Expanded(
//                       child: Text(
//                         label,
//                         style: TextStyle(
//                           fontSize: media.size.width * 0.045,
//                           fontWeight: FontWeight.w500,
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//             if (imagePath != null)
//               Positioned(
//                 top: -50,
//                 bottom: -77,
//                 right: 0,
//                 child: Container(
//                   color: Colors.green,
//                   height: height*0.15,
//                   child: Image.asset(
//                     width: 115,
//                     height: 10,
//                     imagePath!,
//                     // width: media.size.width * 0.25,
//                   ),
//                 ),
//               ),
//           ],
//         ),
//       ),
//     );
//   }
// }
