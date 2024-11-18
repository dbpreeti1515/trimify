import 'package:desa/features/progress/view/widgets/dite_card.dart';
import 'package:desa/features/progress/view/widgets/water_summary_chart.dart';
import 'package:desa/utils/components/text/app_text.dart';
import 'package:desa/utils/constants/app_colors.dart';
import 'package:desa/utils/constants/app_images.dart';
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
        child: Padding(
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
              SizedBox(height: height * 0.04),
              const WaterMonitorRecordWaterSection(),
              SizedBox(height: height * 0.04),

              // -- Today Intake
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
                                  color: AppColor.selectDateCalendarFontColor,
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
                        border:
                            Border.all(color: AppColor.cardBackGroundBlueColor),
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

class WaterIntakeCircle extends StatelessWidget {
  final String waterAmount; // Text for the water amount (e.g., '100 ml')
  final bool isSelected; // Determines if the icon is filled or not

  const WaterIntakeCircle({
    super.key,
    required this.waterAmount,
    required this.isSelected,
  });

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    final Color backgroundColor =
        isSelected ? AppColor.cardBackGroundBlueColor : Colors.white;
    final Color borderColor =
        isSelected ? AppColor.primaryColor1 : Colors.grey.withOpacity(0.5);
    final String iconPath = isSelected
        ? 'assets/fitness/fillWaterDrop.svg'
        : 'assets/fitness/fillWaterDrop.svg';

    return Container(
      width: width * 0.12, // Diameter of the circle
      height: width * 0.12, // Diameter of the circle
      decoration: BoxDecoration(
        color: backgroundColor,
        shape: BoxShape.circle,
        border: Border.all(
          color: borderColor, // Conditional border color
          width: 1.3, // Border width
        ),
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SvgPicture.asset(
            iconPath,
            height: width * 0.05, // Adjust proportionally for the icon size
            width: width * 0.05, // Ensures the icon has a square aspect
            fit: BoxFit
                .contain, // Keeps SVG within bounds and scales proportionally
          ),
          MyManropeText(
            text: waterAmount,
            fontSize: width * 0.02,
          ),
        ],
      ),
    );
  }
}

class WaterMonitorRecordWaterSection extends StatelessWidget {
  const WaterMonitorRecordWaterSection({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;

    final ml = [
      "150 ml",
      "250 ml",
      "350 ml",
      "450 ml",
      "600 ml",
      "1000 ml",
    ];
    return Container(
      color: AppColor.black.withOpacity(0.1),
      height: height * 0.5,
      child: Stack(
        //  crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            children: [
              SizedBox(height: height * 0.1),
              MySofiaSansText(
                text: "0 L",
                fontSize: AppSizer.fontSize34,
                fontWeight: FontWeight.w800,
                color: const Color(0xFF009DEE),
              ),
              SizedBox(height: height * 0.01),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  MyManropeText(
                    text: "0% Completed",
                    color: AppColor.bodyTextColor.withOpacity(0.5),
                    height: width * 0.004,
                    fontWeight: FontWeight.w600,
                    fontSize: AppSizer.fontSize13,
                  ),
                  SizedBox(width: width * 0.02),
                  MyManropeText(
                    text: "Goal: 2.5L",
                    color: AppColor.bodyTextColor,
                    height: width * 0.004,
                    fontWeight: FontWeight.w800,
                    fontSize: AppSizer.fontSize13,
                  ),
                ],
              ),
            ],
          ),
          SizedBox(height: height * 0.02),
          // Wave section
          Positioned.fill(
            child: Align(
              alignment: Alignment.bottomCenter,
              child: ClipRect(
                child: Transform(
                  transform: Matrix4.identity()
                    ..translate(-50.0, -30.0)
                    ..scale(2.0),
                  child: Image.asset(
                    AppImages.wave1,
                    fit: BoxFit.cover,
                    width: width,
                    height: height * 0.3,
                  ),
                ),
              ),
            ),
          ),
          // Image.asset(
          //   AppImages.wave1,
          // ),
          // -- Record Water
          Positioned(
            bottom: 0,
            child: Column(
              children: [
                buildHeading("Select Glass Size"),
                SizedBox(
                  height: height * 0.12,
                  child: ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    scrollDirection: Axis.horizontal,
                    itemCount: ml.length,
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: EdgeInsets.only(right: width * 0.035),
                        child: WaterIntakeCircle(
                          waterAmount: ml[index],
                          isSelected: index == 0,
                        ),
                      );
                    },
                  ),
                ),
                Align(
                  alignment: Alignment.center,
                  child: Container(
                    width: width * 0.4,
                    height: height * 0.054,
                    padding: EdgeInsets.symmetric(
                      horizontal: AppSizer.horizontal20,
                      vertical: AppSizer.vertical5,
                    ),
                    decoration: BoxDecoration(
                        border: Border.all(color: AppColor.primaryColor1),
                        borderRadius: BorderRadius.circular(8),
                        color: AppColor.cardBackGroundBlueColor),
                    child: Center(
                      child: MyManropeText(
                        text: "Record Water",
                        color: AppColor.primaryColor1,
                        fontWeight: FontWeight.w800,
                        fontSize: AppSizer.fontSize14,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          )
        ],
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
