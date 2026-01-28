import 'package:desa/features/profile/controllers/payment_history_controller.dart';
import 'package:desa/utils/components/error_display/erroe_dispaly.dart';
import 'package:desa/utils/components/text/app_text.dart';
import 'package:desa/utils/components/warning_dispaly.dart';
import 'package:desa/utils/constants/app_colors.dart';
import 'package:desa/utils/constants/app_sizer.dart';
import 'package:flutter/material.dart';

import 'package:desa/utils/resuableScreenStructure/resuable_screen_structure.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:shimmer/shimmer.dart';

class PaymentHistoryScreen extends StatefulWidget {
  const PaymentHistoryScreen({super.key});

  @override
  State<PaymentHistoryScreen> createState() => _PaymentHistoryScreenState();
}

class _PaymentHistoryScreenState extends State<PaymentHistoryScreen> {


  final PaymentHistoryController controller =
  Get.put(PaymentHistoryController());
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    controller.fetchPaymentHistory(context);

  }
  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.sizeOf(context).width;
    var height = MediaQuery.sizeOf(context).height;

    return ReusableScreenStructure(
      title: 'Purchase history',
      description: 'Track Your Past Payments and Purchases  ',
      bodyContent: Obx(() {
        if (controller.isLoading.value) {
          return buildShimmer(context); // Show shimmer effect while loading
        }
        if (controller.errorMessage.isNotEmpty) {
          return ErrorDisplay(
              onTap: (){controller.fetchPaymentHistory(context);},
              errorMessage: controller.errorMessage.value);
        }

        if (controller.paymentHistoryData.value == null ||
            controller.paymentHistoryData.value!.data!.isEmpty) {
          return WarningDisplay(
             warningMessage: 'No Data',
          );        }
        return ListView.builder(
          shrinkWrap: true,
          padding: EdgeInsets.zero,
          //  padding: EdgeInsets.symmetric(vertical: AppSizer.vertical10),
          physics: const NeverScrollableScrollPhysics(),
          itemCount: controller.paymentHistoryData.value?.data?.length,
          itemBuilder: (context, index) {
            return Obx(
              () => paymentHistoryContainer(
                  AppSizer.width, AppSizer.height, index, controller, context),
            );
          },
        );
      }),
    );
  }

  Widget buildShimmer(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: 4, // Placeholder count for shimmer
      itemBuilder: (context, index) {
        return Padding(
          padding: EdgeInsets.symmetric(vertical: height * 0.01),
          child: Shimmer.fromColors(
            baseColor: Colors.grey[200]!,
            highlightColor: Colors.grey[100]!,
            child: Container(
              height: height * 0.1,
              width: width,
              decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: BorderRadius.circular(AppSizer.width * 0.013),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget paymentHistoryContainer(double width, double height, int index,
      PaymentHistoryController controller, BuildContext context)
  {
    // Extract payment item for clarity & avoid repetitive lookups
    final paymentItem = controller.paymentHistoryData.value?.data?[index];

    // Defensive null check
    if (paymentItem == null) {
      return const SizedBox(); // or a placeholder widget
    }

    // Normalize status for consistent comparison
    final status = paymentItem.status?.toLowerCase().trim() ?? '';
    final isSuccess = status == 'success';

    return Padding(
      padding: EdgeInsets.symmetric(vertical: height * 0.01),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: width * 0.015),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(width * 0.013),
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(
            vertical: height * 0.015,
            horizontal: width * 0.015,
          ),
          child: Column(
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: EdgeInsets.only(top: height * 0.0025),
                    child: SvgPicture.asset(
                      'assets/profileIcons/purchageHistoryDolarIcon.svg',
                      height: height * 0.02,
                    ),
                  ),
                  SizedBox(width: width * 0.02),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        MyManropeText(
                          text: paymentItem.planTitle ?? '',
                          color: AppColor.primaryColor1,
                          fontWeight: FontWeight.w900,
                          fontSize: width * 0.034,
                        ),
                        SizedBox(
                          width: width * 0.75,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              MyManropeText(
                                text: paymentItem.transactionId ?? '',
                                color: AppColor.greyTextColor,
                                fontWeight: FontWeight.w600,
                                fontSize: width * 0.028,
                              ),
                            ],
                          ),
                        ),
                        MyManropeText(
                          text: paymentItem.purchasedOn ?? '',
                          color: AppColor.greyTextColor,
                          fontWeight: FontWeight.w700,
                          fontSize: width * 0.032,
                        ),
                      ],
                    ),
                  ),
                  Container(
                    height: height * 0.065,
                    // color: Colors.yellow,
                    child: Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Icon(
                            isSuccess ? Icons.check_circle : Icons.cancel,
                            color: isSuccess ? Colors.green : Colors.red,
                            size: width * 0.045,
                          ),
                          SizedBox(height: height * 0.002),
                          Container(
                            decoration: BoxDecoration(
                              color: isSuccess
                                  ? Colors.green.withAlpha(20)
                                  : Colors.red.withAlpha(20),
                              borderRadius: BorderRadius.circular(width * 0.05),
                            ),
                            padding: EdgeInsets.symmetric(
                              horizontal: width * 0.03,
                              vertical: height * 0.003,
                            ),
                            child: MyManropeText(
                              text: isSuccess ? "Paid" : "Failed",
                              color: isSuccess ? Colors.green : Colors.red,
                              fontWeight: FontWeight.w600,
                              fontSize: width * 0.03,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: height * 0.01,),
              SizedBox(
                height: height * 0.036,
                child: ElevatedButton(
                  onPressed: (controller.downloadingIndexes.contains(index))
                      ? null
                      : () {
                          controller.downloadInvoice(
                              context,
                              controller.paymentHistoryData.value!.data![index]
                                      .invoiceUrl ??
                                  '',index);
                        },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColor.white,
                    foregroundColor: AppColor.black,
                    side: const BorderSide(color: AppColor.primaryColor1),
                    padding: EdgeInsets.symmetric(
                      horizontal: width * 0.03,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(width * 0.01),
                    ),
                  ),
                  child: controller.downloadingIndexes.contains(index)
                      ? Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            SizedBox(
                              width: width * 0.04,
                              height: width * 0.04,
                              child: Padding(
                                padding: EdgeInsets.all(width * 0.005),
                                child: const CircularProgressIndicator(
                                  strokeWidth: 1.5,
                                  valueColor: AlwaysStoppedAnimation<Color>(
                                      AppColor.primaryColor1),
                                ),
                              ),
                            ),
                            SizedBox(width: width * 0.02),
                            const MyManropeText(
                              text: "Downloading...",
                              color: AppColor.primaryColor1,
                            ),
                          ],
                        )
                      : SizedBox(
                          width: width * 0.8,
                          child: const Center(
                            child: MyManropeText(
                              text: "Download Invoice",
                              color: AppColor.black,
                            ),
                          ),
                        ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
