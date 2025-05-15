import 'dart:io';

import 'package:desa/data/services/stripe_service.dart';
import 'package:desa/features/authentication/controllers/auth_controller.dart';
import 'package:desa/features/authentication/signUp/controller/sign_up_controller.dart';
import 'package:desa/utils/components/text/app_text.dart';
import 'package:desa/utils/constants/app_colors.dart';
import 'package:desa/widgets/subscriptionPlansDisplayWidget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:get/get.dart';

class SubscriptionBuyScreen extends StatelessWidget {
  SubscriptionBuyScreen({super.key});

  final controller = Get.find<SignUpController>();

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;

    // Trigger fetch when screen builds
    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.getSubscription();
    });
    final authController = AuthController.instance;

    return Stack(
      children: [
        Scaffold(
          backgroundColor: AppColor.cardBackGroundBlueColor,
          appBar: AppBar(
            backgroundColor: AppColor.cardBackGroundBlueColor,
            title: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                MyManropeText(
                  text: "Welcome!", // Capitalize the first letter
                  color: AppColor.primaryColor1,
                  fontSize: width * 0.045,
                ),
                MyManropeText(
                  text: (authController.user.name ?? '').isNotEmpty
                      ? authController.user.name![0].toUpperCase() +
                          authController.user.name!.substring(1)
                      : '', // Capitalize the first letter
                  color: AppColor.primaryColor2,
                  fontSize: width * 0.035,
                ),
              ],
            ),
            actions: [
              IconButton(
                icon: const Icon(
                  Icons.logout,
                  color: AppColor.primaryColor1,
                ),
                iconSize: width * 0.055,
                onPressed: () {
                  authController.logout(context);
                },
              ),

              SizedBox(width: width * 0.01),
              // _buildContinueText(context)
            ],
          ),
          body: SingleChildScrollView(
            child: Column(
              children: [
                _buildHeader(width),
                SizedBox(height: height * 0.03),
                SubscriptionPlansDisplay(
                    subscriptionLoading: controller.subscriptionLoading,
                    subscriptionErrorMessage:
                        controller.subscriptionErrorMessage,
                    subscriptionData: controller.subscriptionData,
                    width: width,
                    height: height,
                    onRetry: controller.getSubscription,
                    onPlanTap: (planId,planPrice ) async{


                      controller.handlePayment(context, planPrice, 'usd', planId);









                      // if (Platform.isAndroid) {
                      //
                      //   var paymentIntentData = await StripePaymentService.createPaymentIntent('10', 'usd');
                      //   if (paymentIntentData == null || paymentIntentData['client_secret'] == null) {
                      //     throw Exception('Failed to create payment intent.');
                      //   }
                      //   await Stripe.instance.initPaymentSheet(
                      //     paymentSheetParameters: SetupPaymentSheetParameters(
                      //       paymentIntentClientSecret: paymentIntentData['client_secret'],
                      //       merchantDisplayName: 'inloveandmercy',
                      //       style: ThemeMode.system,
                      //     ),
                      //   );
                      //   await Stripe.instance.presentPaymentSheet();
                      // }
                    }),
                // Add space at the bottom before the button
                // _buildContinueText(context), // Added continue button
              ],
            ),
          ),
        ),
        Obx(() {
          if (controller.isSubscriptionLoading.value) {
            return Container(
              height: height,
              width: width,
              color: Colors.black26,
              child: const Center(
                child: CircularProgressIndicator(
                  color: AppColor.primaryColor1,
                ),
              ),
            );
          }
          return const SizedBox();
        })
      ],
    );
  }

  Widget _buildHeader(double width) {
    return Column(
      children: [
        Center(
          child: MySofiaSansText(
            text: 'Package Details',
            fontSize: width * 0.09,
            fontWeight: FontWeight.w500,
          ),
        ),
        MyManropeText(
          text: 'Choose the Best Plan That Fits Your Needs',
          color: Colors.black,
          fontSize: width * 0.03,
          fontWeight: FontWeight.w400,
        ),
      ],
    );
  }

  // This is the continue button
  Widget _buildContinueText(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    return Padding(
      padding: EdgeInsets.symmetric(
          horizontal: width * 0.05, vertical: height * 0.02),
      child: GestureDetector(
        onTap: () {
          // context.pushReplacement(AppRoutes.NEW_ONBORDING_SCREEN);
        },
        child: MyManropeText(
          text: 'Use Different to Continue',
          textDecoration: TextDecoration.underline,
        ),
      ),
    );
  }
}




// class SubscriptionScreen extends StatelessWidget {
//   SubscriptionScreen({super.key});
//
//   final controller = Get.find<SignUpController>();
//
//   @override
//   Widget build(BuildContext context) {
//     controller.getSubscription();
//

//     print(controller.subscriptionData.value);
//     double width = MediaQuery.of(context).size.width;
//     double height = MediaQuery.of(context).size.height;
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
//       body: SingleChildScrollView(
//         child: Padding(
//           padding: EdgeInsets.symmetric(horizontal: width * 0.05),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.center,
//             children: [
//               SizedBox(height: height * 0.02),
//               Center(
//                   child: MySofiaSansText(
//                 text: 'Package Details',
//                 fontSize: width * 0.09,
//                 fontWeight: FontWeight.w500,
//               )),
//               MyManropeText(
//                 text: 'Choose the Best Plan That Fits Your Needs',
//                 color: Colors.black,
//                 fontSize: width * 0.03,
//                 fontWeight: FontWeight.w400,
//               ),
//               SizedBox(height: height * 0.03),
//               SubscriptionPlanCard(
//                 title: 'Ultimate Yearly Wellness Plan',
//                 subTitleTitle: 'For Complete transformation.',
//                 timePeriod: " year",
//                 price: '\$120',
//                 // bgImage: 'assets/svg/images/Basic.png',
//                 features: const [
//                   'Personalise Workout Plans',
//                   'Daily Workout Videos',
//                   'AI-Powered Progress Tracking',
//                   'Step Counter & Activity Tracking',
//                   'Weekly Challenges & Leaderboards',
//                 ],
//                 onTap: () {
//                   controller.signUp();
//                   // context.push(AppRoutes.LOGIN_SCREEN);
//                 },
//                 // planType: SubscriptionPlan.Basic,
//                 gradient: const [
//                   AppColor.primaryColor1,
//                   AppColor.primaryColor1,
//                 ],
//               ),
//               SubscriptionPlanCard(
//                 title: '3-Month Jumpstart Plan',
//                 subTitleTitle: 'For Complete transformation.',
//                 timePeriod: " for 3 months",
//                 price: '\$28',
//                 // bgImage: 'assets/svg/images/Startard.png',
//                 features: const [
//                   'Personalized Workout Plans',
//                   'Unlimited messaging',
//                   'AI-Powered Progress Tracking',
//                   'Step Counter & Activity Tracking',
//                   'Weekly Challenges & Leaderboards',
//                 ],
//                 // planType: SubscriptionPlan.Gold,
//                 onTap: () {
//                   context.push(AppRoutes.LOGIN_SCREEN);
//
//                   // controller.updateUserSubscription(
//                   //     plan: SubscriptionPlan.Gold);
//                 },
//                 gradient: const [
//                   AppColor.primaryColor1,
//                   AppColor.primaryColor1,
//                 ],
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

// class SubscriptionPlanCard extends StatelessWidget {
//   final String title;
//   final String subTitleTitle;
//   final String timePeriod;
//   final String price;
//   final List<String> features;
//
//   // final bool isFree;
//
//   List<Color> gradient;
//   final void Function()? onTap;
//
//   // SubscriptionPlan planType;
//
//   SubscriptionPlanCard({
//     required this.title,
//     required this.price,
//     required this.features,
//     required this.gradient,
//     // required this.planType,
//     required this.timePeriod,
//     required this.subTitleTitle,
//     this.onTap,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     double width = MediaQuery.of(context).size.width;
//     double height = MediaQuery.of(context).size.height;
//
//     // Determine whether the user can buy the plan based on their current subscription
//     bool canBuyPlan = true;
//     // Use Obx to observe the user's subscription plan reactively
//     return Padding(
//       padding: EdgeInsets.symmetric(vertical: width * 0.01),
//       child: Card(
//         shape: RoundedRectangleBorder(
//           borderRadius: BorderRadius.circular(width * 0.03),
//         ),
//         elevation: 5,
//         child: Container(
//           decoration: BoxDecoration(
//             boxShadow: [
//               BoxShadow(
//                 blurRadius: 10,
//                 spreadRadius: 2,
//                 color: Colors.grey.shade400,
//                 offset: const Offset(5, 4),
//               ),
//             ],
//             borderRadius: BorderRadius.circular(width * 0.035),
//             gradient: LinearGradient(
//               begin: Alignment.topCenter,
//               end: Alignment.bottomCenter,
//               colors: gradient,
//             ),
//           ),
//           child: Padding(
//             padding: EdgeInsets.only(
//                 left: width * 0.04, right: width * 0.04, top: height * 0.02),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 SizedBox(
//                   height: height * 0.045,
//                   child: Row(
//                     mainAxisAlignment: MainAxisAlignment.start,
//                     crossAxisAlignment: CrossAxisAlignment.end,
//                     children: [
//                       MyManropeText(
//                         text: price,
//                         color: Colors.white,
//                         fontSize: width * 0.08,
//                         fontWeight: FontWeight.w700,
//                       ),
//                       MyManropeText(
//                         text: " / $timePeriod",
//                         color: Colors.white,
//                         fontSize: width * 0.03,
//                         fontWeight: FontWeight.w500,
//                       ),
//                     ],
//                   ),
//                 ),
//                 SizedBox(height: height * 0.015),
//                 MyManropeText(
//                   text: title,
//                   color: Colors.white,
//                   fontSize: width * 0.04,
//                   fontWeight: FontWeight.w600,
//                 ),
//                 MyManropeText(
//                   text: subTitleTitle,
//                   color: Colors.white,
//                   fontSize: width * 0.03,
//                   fontWeight: FontWeight.w500,
//                 ),
//                 if (true) ...[
//                   const SizedBox(height: 10),
//                   Container(
//                     padding: EdgeInsets.symmetric(
//                         vertical: height * 0.018, horizontal: width * 0.03),
//                     decoration: BoxDecoration(
//                         color: Colors.white,
//                         borderRadius: BorderRadius.circular(width * 0.035),
//                         border: Border.all(color: AppColor.primaryColor1)),
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         const MyManropeText(
//                           text: 'Plan Features',
//                           color: Colors.black,
//                           fontWeight: FontWeight.w700,
//                         ),
//                         SizedBox(height: height * 0.018),
//                         Column(
//                           children: features.map((feature) {
//                             return Row(
//                               children: [
//                                 Container(
//                                   padding: EdgeInsets.symmetric(
//                                     vertical: height * 0.012,
//                                     horizontal: width * 0.015,
//                                   ),
//                                   decoration: const BoxDecoration(
//                                     color: AppColor.cardBackGroundBlueColor,
//                                     shape: BoxShape.circle,
//                                   ),
//                                   child: Icon(
//                                     Icons.check,
//                                     color: AppColor.primaryColor1,
//                                     size: width * 0.035,
//                                   ),
//                                 ),
//                                 SizedBox(width: width * 0.05),
//                                 Expanded(
//                                   child: MyManropeText(
//                                     text: feature,
//                                     color: Colors.black,
//                                     textAlign: TextAlign.start,
//                                     fontSize: width * 0.03,
//                                     fontWeight: FontWeight.w600,
//                                   ),
//                                 ),
//                               ],
//                             );
//                           }).toList(),
//                         ),
//                       ],
//                     ),
//                   ),
//                   Center(
//                     child: Container(
//                       margin: EdgeInsets.symmetric(vertical: height * 0.025),
//                       decoration: BoxDecoration(
//                           color: Colors.white,
//                           borderRadius: BorderRadius.circular(width * 0.035),
//                           border: Border.all(color: AppColor.primaryColor1)),
//                       child: InkWell(
//                         onTap: canBuyPlan ? onTap : null,
//                         // Condition to allow onTap
//                         child: Center(
//                           child: Padding(
//                             padding:
//                                 EdgeInsets.symmetric(vertical: height * 0.016),
//                             child: MyManropeText(
//                               text: "Buy Now",
//                               color: AppColor.primaryColor1,
//                               fontSize: width * 0.04,
//                               fontWeight: FontWeight.w700,
//                             ),
//                           ),
//                         ),
//                       ),
//                     ),
//                   ),
//                 ],
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

// enum SubscriptionPlan {
//   Basic,
//   Gold,
//   Platinum,
// }

// extension SubscriptionPlanExtension on SubscriptionPlan {
//   String get name {
//     switch (this) {
//       case SubscriptionPlan.Basic:
//         return "Basic";
//       case SubscriptionPlan.Gold:
//         return "Gold";
//       case SubscriptionPlan.Platinum:
//         return "Platinum";
//     }
//   }
//
//   static SubscriptionPlan fromString(String plan) {
//     switch (plan) {
//       case "Basic":
//         return SubscriptionPlan.Basic;
//       case "Gold":
//         return SubscriptionPlan.Gold;
//       case "Platinum":
//         return SubscriptionPlan.Platinum;
//       default:
//         return SubscriptionPlan.Basic; // Default to Basic
//     }
//   }
// }
