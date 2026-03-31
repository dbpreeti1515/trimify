import 'package:desa/features/stepCounter/widget/stepCounterWidget/view/step_counter_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import '../../../utils/routes/app_pages.dart';

import '../../../utils/components/appbar/transparent_appBar.dart';
import '../../../utils/components/container/disclaimer_container.dart';
import '../../../utils/components/text/app_text.dart';
import '../../../utils/constants/app_colors.dart';
import '../../../utils/constants/app_sizer.dart';
import '../controller/step_counter_controller.dart';
import '../widget/stepCounterGraphSection/view/stepCounter_graph.dart';

class StepCounterScreen extends StatelessWidget {
  StepCounterScreen({super.key});
  final StepCounterController controller =
      Get.isRegistered<StepCounterController>()
          ? Get.find<StepCounterController>() // Get existing controller
          : Get.put(StepCounterController()); // Or create a new one
  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    return Scaffold(
        appBar: const TransparentAppBar(),
        body: RefreshIndicator(
          onRefresh: () async {
            await controller.fetchGraphData();
          },
          child: SingleChildScrollView(
            child: Column(
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: AppSizer.horizontal15,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              MySofiaSansText(
                                text: "Track Your Steps",
                                fontSize: AppSizer.fontSize30,
                                fontWeight: FontWeight.w800,
                              ),
                              SizedBox(height: height * 0.01),
                              MyManropeText(
                                text: "Count your steps and hit your targets",
                                color: AppColor.bodyTextColor,
                                fontWeight: FontWeight.w700,
                                fontSize: AppSizer.fontSize12,
                              ),
                            ],
                          ),
                          IconButton(
                            onPressed: () => context
                                .pushNamed(AppRoute.stepHistoryScreen.name),
                            icon: const Icon(Icons.history,
                                color: AppColor.primaryColor1, size: 30),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                SizedBox(height: height * 0.02),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: width * 0.05),
                  child: StepCounterWidget(),
                ),
                SizedBox(height: height * 0.02),
                const DisclaimerContainer(
                    disclaimer:
                        'If you have any medical conditions that restrict physical activity or step goals, please follow the guidance of your healthcare provider.'),
                StepCounterGraph()
              ],
            ),
          ),
        ));
  }
}
