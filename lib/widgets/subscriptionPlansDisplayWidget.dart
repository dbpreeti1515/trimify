import 'package:desa/features/profile/models/subscriptionModel.dart';
import 'package:desa/utils/components/error_display/erroe_dispaly.dart';
import 'package:desa/utils/components/snackbar/app_snackbar.dart';
import 'package:desa/utils/components/text/app_text.dart';
import 'package:desa/utils/components/warning_dispaly.dart';
import 'package:desa/utils/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shimmer/shimmer.dart';

import '../data/services/stripe_service.dart' show StripePaymentService;

class SubscriptionPlansDisplay extends StatelessWidget {
  final RxBool subscriptionLoading;
  final RxString subscriptionErrorMessage;
  final Rx<SubscriptionModel?> subscriptionData; // Reactive SubscriptionData
  final double width;
  final double height;
  final VoidCallback onRetry; // A callback for retry logic
  final Function(String, String)
      onPlanTap; // Callback for subscription plan onTap

  SubscriptionPlansDisplay({
    required this.subscriptionLoading,
    required this.subscriptionErrorMessage,
    required this.subscriptionData,
    required this.width,
    required this.height,
    required this.onRetry,
    required this.onPlanTap,
  });

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      // Check if loading
      if (subscriptionLoading.value) {
        return _buildLoadingPlans(width, height);
      }

      // Check if error occurred
      if (subscriptionErrorMessage.isNotEmpty) {
        return ErrorDisplay(
          errorMessage: subscriptionErrorMessage.value,
          onTap: onRetry, // Retry logic
          boxHeight: height * 0.8,
        );
      }

      // Check if no plans available
      final dataList = subscriptionData.value?.data ?? [];
      if (dataList.isEmpty) {
        return WarningDisplay(
          iconPath: 'assets/icons/empty.svg',
          boxHeight: height * 0.75,
          warningMessage: 'No Plans Found',
          subWarningMessage: 'We couldn’t load any subscription plans.',
        );
      }

      // Display subscription plans
      return Padding(
        padding: EdgeInsets.symmetric(horizontal: width * 0.05),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // _buildHeader(width),
            // SizedBox(height: height * 0.03),
            ...dataList.map((plan) {
              final featuresList = (plan.features ?? '')
                  .split(',')
                  .map((e) => e.trim())
                  .toList();

              return SubscriptionPlanCard(
                title: plan.title ?? '',
                subTitleTitle: plan.subtitle ?? '',
                timePeriod: plan.duration ?? '',
                price: '\$ ${plan.price ?? ''}',
                features: featuresList,
                isPlanActive: plan.isPlanActive ?? false,
                gradient: const [
                  AppColor.primaryColor1,
                  AppColor.primaryColor1,
                ],
                onTap: () => onPlanTap(plan.id.toString(), plan.price ?? ''),
                //     () async {
                //   await handlePayment(context, plan.price ?? '', "usd",
                //       plan.id.toString() ?? '');
                // },
              );
            }).toList(),
          ],
        ),
      );
    });
  }

  final isLoading = false.obs;

  Future<void> handlePayment(BuildContext context, String amount,
      String currency, String planId) async {
    isLoading.value = true;

    try {
      await StripePaymentService.instance.makePayment(
        amount: amount,
        currency: currency,
        planId: planId,
        context: context,
      );
    } catch (e) {
      AppSnackBar.showToast(message: 'Payment failed.');
    } finally {
      isLoading.value = false;
    }
  }

  // Loading plans while data is fetching
  Widget _buildLoadingPlans(double width, double height) {
    return Column(
      children: List.generate(2, (index) {
        return Shimmer.fromColors(
          baseColor: AppColor.shimmerBaseColor,
          highlightColor: AppColor.shimmerHighlightColor,
          child: Container(
            margin: EdgeInsets.only(bottom: height * 0.02),
            height: height * 0.35,
            width: width * 0.9,
            decoration: BoxDecoration(
              color: AppColor.shimmerContentColor,
              borderRadius: BorderRadius.circular(width * 0.035),
            ),
          ),
        );
      }),
    );
  }
}

class SubscriptionPlanCard extends StatelessWidget {
  final String title;
  final String subTitleTitle;
  final String timePeriod;
  final String price;
  final List<String> features;
  final bool isPlanActive;

  // final bool isFree;

  List<Color> gradient;
  final void Function()? onTap;

  // SubscriptionPlan planType;

  SubscriptionPlanCard({
    required this.title,
    required this.price,
    required this.features,
    required this.gradient,
    required this.timePeriod,
    required this.subTitleTitle,
    required this.isPlanActive,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;

    // Determine whether the user can buy the plan based on their current subscription
    // Use Obx to observe the user's subscription plan reactively
    return Padding(
      padding: EdgeInsets.symmetric(vertical: width * 0.01),
      child: Card(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(width * 0.03),
        ),
        elevation: 5,
        child: Container(
          decoration: BoxDecoration(
            boxShadow: [
              BoxShadow(
                blurRadius: 10,
                spreadRadius: 2,
                color: Colors.grey.shade400,
                offset: const Offset(5, 4),
              ),
            ],
            borderRadius: BorderRadius.circular(width * 0.035),
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: gradient,
            ),
          ),
          child: Padding(
            padding: EdgeInsets.only(
                left: width * 0.04, right: width * 0.04, top: height * 0.02),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  height: height * 0.045,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          MyManropeText(
                            text: price,
                            color: Colors.white,
                            fontSize: width * 0.08,
                            fontWeight: FontWeight.w700,
                          ),
                          MyManropeText(
                            text: " / $timePeriod",
                            color: Colors.white,
                            fontSize: width * 0.03,
                            fontWeight: FontWeight.w500,
                          ),
                        ],
                      ),
                      if(isPlanActive)
                      Container(
                        decoration: BoxDecoration(
                          color: AppColor.primaryColor1,
                          borderRadius: BorderRadius.circular(width * 0.02),
                          border: Border.all(
                            color: AppColor.white,
                            width: width * 0.003,
                          ),
                        ),
                        child: Padding(
                          padding: EdgeInsets.symmetric(
                              vertical: height * 0.008,
                              horizontal: width * 0.018),
                          child: MyManropeText(
                            text: 'Activated Plan',
                            color: Colors.white,
                            fontSize: width * 0.028,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      )
                    ],
                  ),
                ),
                SizedBox(height: height * 0.015),
                MyManropeText(
                  text: title,
                  color: Colors.white,
                  fontSize: width * 0.04,
                  fontWeight: FontWeight.w600,
                ),
                MyManropeText(
                  text: subTitleTitle,
                  color: Colors.white,
                  fontSize: width * 0.03,
                  fontWeight: FontWeight.w500,
                ),
                if (true) ...[
                  const SizedBox(height: 10),
                  Container(
                    padding: EdgeInsets.symmetric(
                        vertical: height * 0.018, horizontal: width * 0.03),
                    decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(width * 0.035),
                        border: Border.all(color: AppColor.primaryColor1)),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const MyManropeText(
                          text: 'Plan Features',
                          color: Colors.black,
                          fontWeight: FontWeight.w700,
                        ),
                        SizedBox(height: height * 0.018),
                        Column(
                          children: features.map((feature) {
                            return Row(
                              children: [
                                Container(
                                  padding: EdgeInsets.symmetric(
                                    vertical: height * 0.012,
                                    horizontal: width * 0.015,
                                  ),
                                  decoration: const BoxDecoration(
                                    color: AppColor.cardBackGroundBlueColor,
                                    shape: BoxShape.circle,
                                  ),
                                  child: Icon(
                                    Icons.check,
                                    color: AppColor.primaryColor1,
                                    size: width * 0.035,
                                  ),
                                ),
                                SizedBox(width: width * 0.05),
                                Expanded(
                                  child: MyManropeText(
                                    text: feature,
                                    color: Colors.black,
                                    textAlign: TextAlign.start,
                                    fontSize: width * 0.03,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            );
                          }).toList(),
                        ),
                      ],
                    ),
                  ),
                  Center(
                    child: Container(
                      margin: EdgeInsets.symmetric(vertical: height * 0.025),
                      decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(width * 0.035),
                          border: Border.all(color: AppColor.primaryColor1)),
                      child: InkWell(
                        onTap: isPlanActive ? null : onTap,
                        // Condition to allow onTap
                        child: Center(
                          child: Padding(
                            padding:
                                EdgeInsets.symmetric(vertical: height * 0.016),
                            child: MyManropeText(
                              text: "Buy Now",
                              color: isPlanActive ? Colors.grey : AppColor.primaryColor1,
                              fontSize: width * 0.04,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
