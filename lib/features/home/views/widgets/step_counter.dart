import 'package:desa/features/home/controllers/home_controller.dart';
import 'package:desa/utils/components/text/app_text.dart';
import 'package:desa/utils/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

import '../../../../utils/constants/app_sizer.dart' show AppSizer;
import '../../../../utils/constants/app_strings.dart';
import '../../../../utils/routes/app_pages.dart';
import '../../../stepCounter/widget/stepCounterWidget/view/step_counter_widget.dart';
import 'home_water_section.dart';

class StepCounter extends StatelessWidget {
  StepCounter({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
              color: Colors.grey.withOpacity(0.1),
              blurRadius: 8,
              spreadRadius: 2)
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header with title and "View Report" button
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              buildSectionHeader(
                AppStrings.stepCounterTitle,
                AppStrings.viewReport,
                width,
                () {
                  context.goNamed(AppRoute.stepCounterScreen.name);
                },
              ),
              MyManropeText(
                text: AppStrings.stepCounterSubTitle,
                color: AppColor.greyTextColor,
                fontSize: AppSizer.fontSize13,
              ),
            ],
          ),

          StepCounterWidget()
        ],
      ),
    );
  }
}
