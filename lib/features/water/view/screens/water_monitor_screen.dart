import 'package:desa/features/water/controllers/water_goal_controller.dart';
import 'package:desa/features/water/view/widgets/water_moniter_graph_section.dart';
import 'package:desa/features/water/view/widgets/water_moniter_today_intake_section.dart';
import 'package:desa/features/water/view/widgets/water_monitor_record_water_section.dart';
import 'package:desa/utils/components/appbar/transparent_appBar.dart';
import 'package:desa/utils/components/text/app_text.dart';
import 'package:desa/utils/constants/app_colors.dart';
import 'package:desa/utils/constants/app_sizer.dart';
import 'package:desa/utils/constants/app_strings.dart';
import 'package:flutter/material.dart';

class WaterMonitorScreen extends StatelessWidget {
  const WaterMonitorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;

    // Example refresh function
    Future<void> refreshData() async {
      final waterGoalController = WaterGoalController.intance;
      waterGoalController.refershAllData();
    }

    return Scaffold(
      appBar: const TransparentAppBar(),
      body: RefreshIndicator(
        onRefresh: refreshData,
        color: AppColor.primaryColor1,
        child: SingleChildScrollView(
          // physics: const BouncingScrollPhysics(),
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
              const WaterMoniterTodayIntakeSection(),
              // -- Graph Section
              const WaterMoniterGraphSection(),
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
