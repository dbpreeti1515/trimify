import 'package:desa/features/water/controllers/water_goal_controller.dart';
import 'package:desa/features/water/view/widgets/record_water_section.dart';
import 'package:desa/features/water/view/widgets/water_moniter_graph_section.dart';
import 'package:desa/features/water/view/widgets/water_moniter_today_intake_section.dart';
import 'package:desa/features/water/view/widgets/water_monitor_record_water_section.dart';
import 'package:desa/features/weight/controllers/weight_controller.dart';
import 'package:desa/features/weight/view/widgets/record_weight_section.dart';
import 'package:desa/features/weight/view/widgets/weight_moniter_graph_section.dart';
import 'package:desa/features/weight/view/widgets/weight_moniter_toady_track_section.dart';
import 'package:desa/utils/components/appbar/transparent_appBar.dart';
import 'package:desa/utils/components/buttons/how_we_make_recommendations_button.dart';
import 'package:desa/utils/components/text/app_text.dart';
import 'package:desa/utils/constants/app_colors.dart';
import 'package:desa/utils/constants/app_sizer.dart';
import 'package:desa/utils/constants/app_strings.dart';
import 'package:desa/utils/loaders/loader/animated_loader.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class WeightMonitorScreen extends StatelessWidget {
  const WeightMonitorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    final weightController = Get.put(WeightController());

    //  weightController.fetchWaterGoal(context);
    // Example refresh function
    Future<void> refreshData() async {
      weightController.refershAllData(context);
    }

    return Scaffold(
      appBar: const TransparentAppBar(),
      body: RefreshIndicator(
        onRefresh: refreshData,
        color: AppColor.primaryColor1,
        child: SingleChildScrollView(
          // physics: const BouncingScrollPhysics(),
          child: Obx(
            () {
              return Column(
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
                          text: AppStrings.weightMonitor,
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
                  if (weightController.isGoalLoading) ...[
                    SizedBox(
                      height: height * 0.75,
                      child: const Center(
                        child: AnimatedLoading(
                          text: "Loading Weight",
                        ),
                      ),
                    )
                  ] else
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // SizedBox(height: height * 0.03),
                        // -- Record Weight
                        const RecordWeightSection(),
                        // -- Today's weight record
                        const WeightMoniterToadyTrackSection(),
                        // -- Last Week Weight Record
                        // -- Graph Section
                        const WeightMoniterGraphSection(),
                        SizedBox(height: height * 0.03),

                        const RecommendationsButton(),
                        SizedBox(height: height * 0.03),
                      ],
                    )
                ],
              );
            },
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
