import 'package:desa/features/weight/controllers/weight_controller.dart';
import 'package:desa/utils/components/dateFormater/date_formet.dart';
import 'package:desa/utils/components/error_display/erroe_dispaly.dart';
import 'package:desa/utils/components/text/app_text.dart';
import 'package:desa/utils/constants/app_colors.dart';
import 'package:desa/utils/constants/app_sizer.dart';
import 'package:desa/utils/constants/app_svg.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

class WeightMoniterToadyTrackSection extends StatelessWidget {
  const WeightMoniterToadyTrackSection({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    final controller = Get.put(WeightController());
    // controller.refershAllData(context);
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: AppSizer.horizontal15,
        vertical: AppSizer.vertical10,
      ),
      child: Column(
        children: [
          Container(
            width: width,
            padding: EdgeInsets.symmetric(
              horizontal: width * 0.04,
              vertical: height * 0.01,
            ),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: AppColor.black.withOpacity(0.08),
                  blurRadius: 6,
                )
              ],
              borderRadius: BorderRadius.circular(8),
            ),
            child: Obx(
              () => Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: height * 0.01),
                  MyManropeText(
                    text: "Today's Weight Track",
                    color: AppColor.primaryColor1,
                    fontWeight: FontWeight.w900,
                    fontSize: AppSizer.fontSize14,
                  ),
                  SizedBox(height: height * 0.02),
                  if (controller.isSummaryLoading) ...[
                    SizedBox(
                      height: height * 0.2,
                      child: const Center(
                        child: CircularProgressIndicator(
                          color: AppColor.primaryColor1,
                        ),
                      ),
                    )
                  ] else if (controller.summaryError != "") ...[
                    ErrorDisplay(
                      onTap: () => controller.fetchWeightSummary(context),
                      errorMessage: controller.summaryError,
                      boxHeight: height * 0.25,
                    ),
                  ]
                  else if (controller.waterGoal.data == null ||
                      controller.waterGoal.data?.today == null ||controller.waterGoal.data!.today!.isEmpty) ...[
                    Container(
                      width: width,
                      padding: EdgeInsets.symmetric(
                        vertical: AppSizer.vertical10,
                        horizontal: width * 0.16,
                      ),
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(width * 0.02),
                          border: Border.all(
                              color: AppColor.greyTextColor.withOpacity(0.2))),
                      child: Column(
                        children: [
                          SvgPicture.asset(
                            AppSvg.weightIcon,
                            width: width * 0.1,
                          ),
                          SizedBox(height: height * 0.012),
                          MyManropeText(
                            text: "No Weight Logged Yet \nTime to Record!",
                            color: AppColor.primaryColor1,
                            height: width * 0.0044,
                            fontWeight: FontWeight.w900,
                            fontSize: AppSizer.fontSize14,
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: height * 0.012),
                  ]
                    else ...[
                    SizedBox(height: height * 0.01),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            SvgPicture.asset(
                              AppSvg.weightIcon,
                              width: width * 0.05,
                            ),
                            SizedBox(width: width * 0.03),
                            MyManropeText(
                              text: formatTime(controller
                                          .waterGoal.data?.today?.updatedAt ??
                                      '') ??
                                  "",
                              fontSize: AppSizer.fontSize14,
                              fontWeight: FontWeight.w800,
                            ),
                            const Spacer(),
                            Row(
                              children: [
                                MyManropeText(
                                  text: controller.waterGoal.data?.today?.weight
                                          ?.toStringAsFixed(2) ??
                                      "",
                                  fontSize: AppSizer.fontSize14,
                                  color: AppColor.bodyTextColor,
                                  fontWeight: FontWeight.w600,
                                ),
                                SizedBox(
                                  width: width * 0.01,
                                ),
                                MyManropeText(
                                  text: controller.waterGoal.data?.today?.unit
                                          .toString() ??
                                      "",
                                  fontSize: AppSizer.fontSize14,
                                  color: AppColor.bodyTextColor,
                                  fontWeight: FontWeight.w600,
                                ),
                              ],
                            )
                          ],
                        ),
                        SizedBox(height: height * 0.02),
                        RichText(
                          textAlign: TextAlign.start,
                          text: TextSpan(
                            style: GoogleFonts.manrope(
                              fontSize: AppSizer.fontSize13,
                              fontWeight: FontWeight.w400,
                              color: Colors.black87, // Matches text color
                            ),
                            children: [
                              TextSpan(
                                text: 'Note: ',
                                style: GoogleFonts.manrope(
                                  fontWeight: FontWeight.bold,
                                  fontSize: AppSizer.fontSize10,
                                ),
                              ),
                              TextSpan(
                                text:
                                    "Entered the wrong weight? You can update it by recording a new entry.",
                                style: GoogleFonts.manrope(
                                  color: AppColor.bodyTextColor,
                                  fontSize: AppSizer.fontSize10,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ]
                ],
              ),
            ),
          ),
          if (controller.waterGoal.data?.lastWeek?.isNotEmpty ?? false) ...[
            SizedBox(height: height * 0.025),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                MyManropeText(
                  text: "Last Week Weight Record",
                  color: AppColor.primaryColor1,
                  fontWeight: FontWeight.w900,
                  fontSize: AppSizer.fontSize14,
                ),
                SizedBox(height: height * 0.01),
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  padding: EdgeInsets.zero,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: height * 0.05,
                    crossAxisSpacing: width * 0.2,
                    // Adjust the aspect ratio as needed to control item height
                    childAspectRatio: 1.9,
                  ),

                  itemCount: controller.waterGoal.data?.lastWeek?.length ?? 0,
                  itemBuilder: (context, index) {
                    final data = controller.waterGoal.data?.lastWeek?[index];
                    return Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(8),
                        boxShadow: [
                          BoxShadow(
                              color: AppColor.black.withOpacity(0.08),
                              blurRadius: 6,
                              spreadRadius: 3)
                        ],
                      ),
                      child: Padding(
                        padding: EdgeInsets.only(left: width * 0.05),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            MyManropeText(
                              text: data?.day ?? "",
                              fontSize: AppSizer.fontSize14,
                              fontWeight: FontWeight.w800,
                            ),
                            MyManropeText(
                              text: data?.weightKg.toString() ?? "",
                              fontSize: AppSizer.fontSize17,
                              color: AppColor.primaryColor2,
                              fontWeight: FontWeight.w600,
                            )
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          ]
        ],
      ),
    );
  }
}
