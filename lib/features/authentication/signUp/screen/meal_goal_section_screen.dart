import 'package:desa/features/authentication/signUp/controller/sign_up_controller.dart';
import 'package:desa/utils/components/text/app_text.dart';
import 'package:desa/utils/constants/app_colors.dart';
import 'package:desa/utils/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

class MealGoalSectionScreen extends StatelessWidget {
  const MealGoalSectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context);
    final width = media.size.width;
    final height = media.size.height;

    SignUpController controller = Get.find<SignUpController>();

    final List<String> goalNames = [
      'Lose Weight',
      'Maintain Weight',
      'Gain Muscle',
      'Manage Hypertension',
      'Manage Diabetes',
      'Prevent Chronic Disease'
    ];
 String currentGender= controller.selectedGender.value;
 if(currentGender == 'Other'){
   currentGender = 'Female';
 }


    final List<String> images = [
      'assets/signUpAssect/${currentGender}GoalSelection/Mask group.png',
      'assets/signUpAssect/${currentGender}GoalSelection/Miantain Weight.png',
      'assets/signUpAssect/${currentGender}GoalSelection/Miantain Weight-1.png',
      'assets/signUpAssect/FemaleGoalSelection/Miantain Weight-2.png',
      'assets/signUpAssect/FemaleGoalSelection/Miantain Weight-3.png',
      'assets/signUpAssect/FemaleGoalSelection/Miantain Weight-4.png',
    ];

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
        padding: EdgeInsets.symmetric(horizontal: width * 0.05),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            MyManropeText(
              text: "What is your main goal?",
              fontSize: width * 0.052,
            ),
            MyManropeText(
              text:
                  "(Your goal shapes your diet and workout plan. We'll tailor the best mix of strength, cardio, and nutrition for you.)",
              fontSize: width * 0.03,
              fontWeight: FontWeight.w600,
            ),
            SizedBox(height: height * 0.05),
            // Goal Selection Grid
            Expanded(
              child: GridView.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2, // 2 items per row
                  crossAxisSpacing: width * 0.04, // Use proportional spacing
                  mainAxisSpacing: height * 0.03, // Use proportional spacing
                ),
                itemCount: goalNames.length,
                itemBuilder: (context, index) {
                  print(index);
                  print("((((((((((((((((((((((object))))))))))))))))))))))");
                  return GestureDetector(
                    onTap: () {
                      controller.selectGoal(goalNames[index]); // Update selected goal
                      print(controller.selectedGoal.value);
                      context.push(AppRoutes.CURRENT_BODY_SHAPE_SCREEN);
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.withOpacity(0.2),
                            blurRadius: 8,
                            spreadRadius: 4,
                          ),
                        ],
                      ),
                      child: Stack(
                        children: [
                          Align(
                            alignment: Alignment.bottomRight,
                            child: Image.asset(
                              images[index],
                              width: width * 0.36, // Proportional image width
                            ),
                          ),
                          Container(
                            padding: EdgeInsets.symmetric(
                                horizontal: width * 0.03,
                                vertical: height * 0.018),
                            child: MyManropeText(
                              text: goalNames[index],
                              fontSize: width * 0.04,
                            ),
                          ),
                        ],
                      ),
                    ),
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

// class MealGoalSectionScreen extends StatelessWidget {
//   const MealGoalSectionScreen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     final media = MediaQuery.of(context);
//     final width = media.size.width;
//     final height = media.size.height;
//
//     SignUpController controller = Get.find<SignUpController>();
//
//     return Scaffold(
//       backgroundColor: AppColor.cardBackGroundBlueColor,
//       appBar: AppBar(
//         backgroundColor: AppColor.cardBackGroundBlueColor,
//         leading: IconButton(
//           onPressed: () {
//             Navigator.pop(context);
//           },
//           icon: Icon(
//             Icons.arrow_back_ios,
//             color: AppColor.primaryColor1,
//             size: width * 0.05,
//           ),
//         ),
//       ),
//       body: Padding(
//         padding: EdgeInsets.symmetric(horizontal: width * 0.05),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             MyManropeText(
//               text: "What is your main goal?",
//               fontSize: width * 0.052,
//             ),
//             MyManropeText(
//               text:
//                   "(Your goal shapes your diet and workout plan. We'll tailor the best mix of strength, cardio, and nutrition for you.)",
//               fontSize: width * 0.03,
//               fontWeight: FontWeight.w600,
//             ),
//             SizedBox(height: height * 0.05),
//             // Goal Selection Grid
//             Expanded(
//               child: GridView.builder(
//                 gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//                   crossAxisCount: 2, // 2 items per row
//                   crossAxisSpacing: 15,
//                   mainAxisSpacing: 15,
//                 ),
//                 itemCount: 6,
//                 itemBuilder: (context, index) {
//                   List<String> goalNames = [
//                     'Lose Weight',
//                     'Maintain Weight',
//                     'Gain Muscle',
//                     'Manage Hypertension',
//                     'Manage Diabetes',
//                     'Prevent Chronic Disease'
//                   ];
//
//
//                   List<String> images = [
//                     'assets/signUpAssect/goalSelection/Mask group.png',
//                     // Add your image paths here
//                     'assets/signUpAssect/goalSelection/Miantain Weight.png',
//                     // Add your image paths here
//                     'assets/signUpAssect/goalSelection/Miantain Weight-1.png',
//                     // Add your image paths here
//                     'assets/signUpAssect/goalSelection/Miantain Weight-2.png',
//                     // Add your image paths here
//                     'assets/signUpAssect/goalSelection/Miantain Weight-3.png',
//                     // Add your image paths here
//                     'assets/signUpAssect/goalSelection/Miantain Weight-4.png',
//                     // Add your image paths here
//                   ];
//
//                   return GestureDetector(
//                     onTap: () {
//
//                     },
//                     child: Container(
//                       decoration: BoxDecoration(
//                         color: Colors.white,
//                         borderRadius: BorderRadius.circular(16),
//                         boxShadow: [
//                           BoxShadow(
//                             color: Colors.grey.withOpacity(0.2),
//                             blurRadius: 8,
//                             spreadRadius: 4,
//                           ),
//                         ],
//                       ),
//                       child: Stack(
//                         // mainAxisAlignment: MainAxisAlignment.end,
//                         // crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Align(
//                             alignment: Alignment.bottomRight,
//                             child: Image.asset(
//                               images[index],
//                               width: width * 0.36,
//                             ),
//                           ),
//                           Container(
//                             padding: EdgeInsets.symmetric(
//                                 horizontal: width * 0.03,
//                                 vertical: height * 0.018),
//                             child: MyManropeText(
//                               text: goalNames[index],
//                               fontSize: width * 0.043,
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   );
//                 },
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
