import 'package:desa/features/progress/view/widgets/water_monitor_record_water_section.dart';
import 'package:desa/features/progress/view/widgets/water_summary_chart.dart';
import 'package:desa/utils/components/text/app_text.dart';
import 'package:desa/utils/constants/app_colors.dart';
import 'package:desa/utils/constants/app_sizer.dart';
import 'package:desa/utils/constants/app_strings.dart';
import 'package:desa/utils/constants/app_svg.dart';
import 'package:desa/utils/datePicker/date_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

class WaterMonitorScreen extends StatelessWidget {
  const WaterMonitorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;

    Future<void> selectDate(BuildContext context) async {
      final DateTime? pickedDate = await showAppDatePicker(
        context: context,
        initialDate: DateTime.now(),
        firstDate: DateTime(2000),
        lastDate: DateTime(2100),
        switchToInputEntryModeIcon: Icon(
          Icons.edit,
          color: AppColor.white,
          size: width * 0.06,
        ),
        switchToCalendarEntryModeIcon: Icon(
          Icons.calendar_today,
          color: AppColor.white,
          size: width * 0.06,
        ),
        builder: (BuildContext context, Widget? child) {
          return Theme(
            data: ThemeData.light().copyWith(
              colorScheme: const ColorScheme.light(
                primary: AppColor.primaryColor1,
                onPrimary: Colors.white,
                onSurface: Colors.black,
              ),
              dialogBackgroundColor: Colors.white,
            ),
            child: child!,
          );
        },
      );

      if (pickedDate != null) {
        // Do something with the selected date
        print("Selected date: ${pickedDate.toLocal()}");
      }
    }

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_ios_new,
            size: width * 0.045,
          ),
          onPressed: () => context.pop(),
        ),
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // -- Headings
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: AppSizer.horizontal15,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  MySofiaSansText(
                    text: AppStrings.waterMoniter,
                    fontSize: AppSizer.fontSize30,
                    fontWeight: FontWeight.w800,
                  ),
                  SizedBox(height: height * 0.01),
                  MyManropeText(
                    text: AppStrings.waterMoniterSubHeading,
                    color: AppColor.bodyTextColor,
                    height: width * 0.004,
                    fontWeight: FontWeight.w700,
                    fontSize: AppSizer.fontSize12,
                  ),
                ],
              ),
            ),
            // -- Water Monitor
            const WaterMonitorRecordWaterSection(),
            // -- Today Intake
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: AppSizer.horizontal15,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: width * 0.04,
                      vertical: height * 0.02,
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
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        buildHeading("Today's Intake"),
                        SizedBox(height: height * 0.02),
                        Container(
                          width: width,
                          padding: EdgeInsets.symmetric(
                            vertical: AppSizer.vertical10,
                            horizontal: width * 0.16,
                          ),
                          decoration: BoxDecoration(
                            border: Border.all(
                                color: const Color.fromARGB(255, 228, 98, 111),
                                width: 1.6),
                            borderRadius: BorderRadius.circular(8),
                            color: const Color(0xFFFFDFE2),
                          ),
                          child: Column(
                            children: [
                              SvgPicture.asset(
                                AppSvg.glassIcon,
                                width: width * 0.14,
                              ),
                              SizedBox(height: height * 0.012),
                              MyManropeText(
                                text:
                                    "No Water Logged Yet \nTime to Hydrate Your Body!",
                                color: AppColor.primaryColor1,
                                height: width * 0.0044,
                                fontWeight: FontWeight.w900,
                                fontSize: AppSizer.fontSize14,
                                textAlign: TextAlign.center,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: height * 0.04),
                  // -- Water Summary
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: width * 0.04,
                      vertical: height * 0.02,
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
                    child: Column(
                      children: [
                        Row(
                          children: [
                            buildHeading("Water Summary"),
                            const Spacer(),
                            InkWell(
                              onTap: () => selectDate(context),
                              child: Container(
                                padding: const EdgeInsets.all(6),
                                decoration: BoxDecoration(
                                  color: AppColor.cardBackGroundBlueColor,
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                child: Row(
                                  children: [
                                    SizedBox(width: width * 0.01),
                                    SvgPicture.asset(
                                      AppSvg.calenderIcon,
                                      width: width * 0.045,
                                    ),
                                    SizedBox(width: width * 0.02),
                                    MyManropeText(
                                      text: "Select date",
                                      color:
                                          AppColor.selectDateCalendarFontColor,
                                      height: width * 0.004,
                                      fontWeight: FontWeight.w700,
                                      fontSize: AppSizer.fontSize12,
                                    ),
                                    SizedBox(width: width * 0.01),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: height * 0.026),
                        Container(
                          width: AppSizer.width * 0.28,
                          padding: const EdgeInsets.symmetric(
                              horizontal: 14, vertical: 7),
                          decoration: BoxDecoration(
                            border: Border.all(
                                color: AppColor.cardBackGroundBlueColor),
                            borderRadius: BorderRadius.circular(8.0),
                            color: AppColor.primaryColor1,
                          ),
                          child: Center(
                            child: MyManropeText(
                              text: "TODAY",
                              color: Colors.white,
                              fontWeight: FontWeight.w500,
                              fontSize: AppSizer.fontSize12,
                            ),
                          ),
                        ),
                        SizedBox(height: height * 0.01),
                        const WaterSummaryChart(),
                      ],
                    ),
                  ),
                  SizedBox(height: height * 0.024),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildHeading(String text) {
    return MyManropeText(
      text: text,
      color: AppColor.primaryColor1,
      fontWeight: FontWeight.w900,
      fontSize: AppSizer.fontSize14,
    );
  }
}
