import 'package:desa/utils/components/dateFormater/date_formet.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import '../../../../../utils/components/text/app_text.dart';
import '../../../../../utils/constants/app_colors.dart';
import '../../../../../utils/constants/app_sizer.dart';
import '../../../../../utils/constants/app_svg.dart';
import '../../../controller/step_counter_controller.dart';
import '../../stepCounterWidget/controller/stepCounter_widget_controller.dart';

class StepCounterGraph extends StatelessWidget {
  StepCounterGraph({super.key});

  final StepCounterController controller = Get.put(StepCounterController());
  final StepCounterWidgetController stepController =
  Get.isRegistered<StepCounterWidgetController>()
      ? Get.find<StepCounterWidgetController>() // Get existing controller
      : Get.put(StepCounterWidgetController()); // Or create a new one
  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;

    return Obx(() {
      // Show loader if fetching
      // if (controller.isGraphLoading.value) {
      //   return const Center(child: CircularProgressIndicator());
      // }



      // Use controller values for graph
      final maxY = controller.maxY.value.toDouble();
      final intervalVal = controller.intervalVal.value;
      final bottomTitles = controller.bottomTitles;
      final barValues = controller.barValues;

      // Generate Y-axis labels dynamically
      final List<String> yAxisLabels = List.generate(6, (index) {
        int stepValue = (intervalVal * index).round();
        if (stepValue >= 1000) {
          return "${(stepValue / 1000).toStringAsFixed(1)}k";
        }
        return stepValue.toString();
      });

      // TODAY steps (last bar value or 0)

      final todaySteps = stepController.steps.value.toString();

      // final todaySteps = controller.graphDataFromBackend.value?.todaySteps??'0';
      // barValues.isNotEmpty ? barValues.last.toInt().toString() : "0";
      final todayDate = formatDate(controller.todayDate.value.toString());
      print(todayDate);
      print(todaySteps);
      print("@@@");

      return Padding(
        padding: EdgeInsets.symmetric(
            horizontal: width * 0.05, vertical: height * 0.02),
        child: Container(
          padding: EdgeInsets.symmetric(
              horizontal: width * 0.035, vertical: height * 0.02),
          decoration: BoxDecoration(
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.08),
                blurRadius: 6,
              ),
            ],
            borderRadius: BorderRadius.circular(8),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header Section
              Row(
                children: [
                  MyManropeText(
                    text: "My Steps Summary",
                    color: AppColor.primaryColor1,
                    fontWeight: FontWeight.w900,
                    fontSize: AppSizer.fontSize14,
                  ),
                  const Spacer(),
                  InkWell(
                    onTap: () => controller.selectWeek(context),
                    child: Container(
                      padding: EdgeInsets.symmetric(
                          horizontal: width * .01, vertical: height * .01),
                      decoration: BoxDecoration(
                        color: AppColor.cardBackGroundBlueColor,
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Row(
                        children: [
                          SvgPicture.asset(
                            AppSvg.calenderIcon,
                            width: width * 0.045,
                          ),
                          SizedBox(width: width * 0.02),
                          MyManropeText(
                            text: "Select Week",
                            color: AppColor.selectDateCalendarFontColor,
                            fontWeight: FontWeight.w700,
                            fontSize: AppSizer.fontSize12,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),

              SizedBox(height: height * 0.015),

              // TODAY & TOTAL container
              Container(
                padding: EdgeInsets.symmetric(
                    horizontal: width * 0.05, vertical: height * 0.015),
                decoration: BoxDecoration(
                    color: AppColor.primaryColor1,
                    borderRadius: BorderRadius.circular(width * 0.02)),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        MyManropeText(
                          text: "TODAY",
                          color: AppColor.white,
                          fontSize: width * 0.038,
                        ),
                        MyManropeText(
                          text: todaySteps,
                          color: AppColor.white,
                          fontSize: width * 0.042,
                          fontWeight: FontWeight.w700,
                        ),
                      ],
                    ),
                    SizedBox(height: height * 0.005),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        MyManropeText(
                          text: todayDate,
                          color: AppColor.white,
                          fontSize: width * 0.042,
                          fontWeight: FontWeight.w700,
                        ),
                        MyManropeText(
                          text: "TOTAL",
                          color: AppColor.white,
                          fontSize: width * 0.03,
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              SizedBox(height: height * 0.035),

              // Bar Chart
              AspectRatio(
                aspectRatio: 1.6,
                child: BarChart(
                  BarChartData(
                    maxY: maxY,
                    alignment: BarChartAlignment.spaceAround,
                    gridData: FlGridData(
                      show: true,
                      horizontalInterval: intervalVal,
                      getDrawingHorizontalLine: (value) {
                        return FlLine(
                          color: Colors.grey.shade200,
                          strokeWidth: 1,
                        );
                      },
                    ),
                    titlesData: FlTitlesData(
                      leftTitles: AxisTitles(
                        sideTitles: SideTitles(
                          showTitles: true,
                          reservedSize: width * 0.085,
                          interval: intervalVal,
                          getTitlesWidget: (value, _) {
                            final index = (value / intervalVal).round();
                            if (index >= 0 && index < yAxisLabels.length) {
                              return MyManropeText(
                                text: yAxisLabels[index],
                                fontSize: width * 0.03,
                                fontWeight: FontWeight.w500,
                              );
                            }
                            return const SizedBox.shrink();
                          },
                        ),
                      ),
                      bottomTitles: AxisTitles(
                        sideTitles: SideTitles(
                          showTitles: true,
                          getTitlesWidget: (value, _) {
                            final index = value.toInt();
                            if (index < bottomTitles.length) {
                              return Padding(
                                padding: EdgeInsets.only(top: height * 0.01),
                                child: Transform.rotate(
                                  angle: -0.5, // rotate for readability
                                  child: MyManropeText(
                                    text: bottomTitles[index],
                                    fontSize: width * 0.029,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              );
                            }
                            return const SizedBox.shrink();
                          },
                        ),
                      ),
                      topTitles: const AxisTitles(
                        sideTitles: SideTitles(showTitles: false),
                      ),
                      rightTitles: const AxisTitles(
                        sideTitles: SideTitles(showTitles: false),
                      ),
                    ),
                    borderData: FlBorderData(show: false),
                    barGroups: List.generate(
                      barValues.length,
                          (index) => BarChartGroupData(
                        x: index,
                        barRods: [
                          BarChartRodData(
                            toY: barValues[index],
                            width: width * 0.055,
                            borderRadius: const BorderRadius.only(
                              topLeft: Radius.circular(6),
                              topRight: Radius.circular(6),
                            ),
                            color: AppColor.primaryColor3,
                            backDrawRodData: BackgroundBarChartRodData(
                              show: true,
                              toY: maxY,
                              color: Colors.grey.shade200,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    });
  }
}

// class StepCounterGraph extends StatelessWidget {
//   StepCounterGraph({super.key});
//
//   final StepCounterController controller = Get.put(StepCounterController());
//
//   @override
//   Widget build(BuildContext context) {
//     final height = MediaQuery.of(context).size.height;
//     final width = MediaQuery.of(context).size.width;
//     controller.fetchGraphData();
//     return Obx(() {
//       if (controller.isGraphLoading.value) {
//         return const Center(child: CircularProgressIndicator());
//       }
//
//       if (controller.graphErrorMessage.value.isNotEmpty) {
//         return Center(child: Text(controller.graphErrorMessage.value));
//       }
//
//       final graphData = controller.graphDataFromBackend.value;
//       if (graphData == null) {
//         return const Center(child: Text("No graph data available"));
//       }
//
//       // ✅ Convert API Strings to int safely
//       final int maxY = int.tryParse(graphData.targetSteps) ?? 12000;
//       final double intervalVal = (maxY / 6).toDouble();
//
//       // ✅ Generate Y-axis labels dynamically
//       final List<String> yAxisLabels = List.generate(6, (index) {
//         int stepValue = (intervalVal * index).round();
//         if (stepValue >= 1000) {
//           return "${(stepValue / 1000).toStringAsFixed(1)}k";
//         }
//         return stepValue.toString();
//       });
//
//       // ✅ Bottom titles from API
//       final List<String> bottomTitles =
//       graphData.graph.map((e) => e.date).toList();
//
//       // ✅ Bar values from API
//       final List<double> barValues = graphData.graph
//           .map((e) => double.tryParse(e.steps) ?? 0.0)
//           .toList();
//
//       return Padding(
//         padding: EdgeInsets.symmetric(
//             horizontal: width * 0.05, vertical: height * 0.02),
//         child: Container(
//           padding: EdgeInsets.symmetric(
//               horizontal: width * 0.035, vertical: height * 0.02),
//           decoration: BoxDecoration(
//             color: Colors.white,
//             boxShadow: [
//               BoxShadow(
//                 color: Colors.black.withOpacity(0.08),
//                 blurRadius: 6,
//               ),
//             ],
//             borderRadius: BorderRadius.circular(8),
//           ),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               // Header Section
//               Row(
//                 children: [
//                   MyManropeText(
//                     text: "My Steps Summary",
//                     color: AppColor.primaryColor1,
//                     fontWeight: FontWeight.w900,
//                     fontSize: AppSizer.fontSize14,
//                   ),
//                   const Spacer(),
//                   InkWell(
//                     onTap: () => controller.selectWeek(context),
//                     child: Container(
//                       padding: EdgeInsets.symmetric(
//                           horizontal: width * .01, vertical: height * .01),
//                       decoration: BoxDecoration(
//                         color: AppColor.cardBackGroundBlueColor,
//                         borderRadius: BorderRadius.circular(6),
//                       ),
//                       child: Row(
//                         children: [
//                           SizedBox(width: width * 0.01),
//                           SvgPicture.asset(
//                             AppSvg.calenderIcon,
//                             width: width * 0.045,
//                           ),
//                           SizedBox(width: width * 0.02),
//                           MyManropeText(
//                             text: "Select Week",
//                             color: AppColor.selectDateCalendarFontColor,
//                             height: width * 0.004,
//                             fontWeight: FontWeight.w700,
//                             fontSize: AppSizer.fontSize12,
//                           ),
//                           SizedBox(width: width * 0.01),
//                         ],
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//
//               SizedBox(height: height * 0.015),
//               Container(
//                 padding: EdgeInsets.symmetric(
//                     horizontal: width * 0.05, vertical: height * 0.015),
//                 decoration: BoxDecoration(
//                     color: AppColor.primaryColor1,
//                     borderRadius: BorderRadius.circular(width * 0.02)),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       children: [
//                         MyManropeText(
//                           text: "TODAY",
//                           color: AppColor.white,
//                           fontSize: width * 0.038,
//                         ),
//                         MyManropeText(
//                           text: (graphData.graph.isNotEmpty
//                               ? graphData.graph.last.steps
//                               : "0")
//                               .toString(),
//                           color: AppColor.white,
//                           fontSize: width * 0.042,
//                           fontWeight: FontWeight.w700,
//                         )
//                       ],
//                     ),
//                     SizedBox(height: height * 0.005),
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       children: [
//                         MyManropeText(
//                           text: (graphData.graph.isNotEmpty
//                               ? graphData.graph.last.date
//                               : "-"),
//                           color: AppColor.white,
//                           fontSize: width * 0.042,
//                           fontWeight: FontWeight.w700,
//                         ),
//                         MyManropeText(
//                           text: "TOTAL",
//                           color: AppColor.white,
//                           fontSize: width * 0.03,
//                         )
//                       ],
//                     )
//                   ],
//                 ),
//               ),
//
//               SizedBox(height: height * 0.035),
//
//               // Bar Chart
//               AspectRatio(
//                 aspectRatio: 1.6,
//                 child: BarChart(
//                   BarChartData(
//                     maxY: maxY.toDouble(),
//                     alignment: BarChartAlignment.spaceAround,
//                     gridData: FlGridData(
//                       show: true,
//                       horizontalInterval: intervalVal,
//                       getDrawingHorizontalLine: (value) {
//                         return FlLine(
//                           color: Colors.grey.shade200,
//                           strokeWidth: 1,
//                         );
//                       },
//                     ),
//                     titlesData: FlTitlesData(
//                       leftTitles: AxisTitles(
//                         sideTitles: SideTitles(
//                           showTitles: true,
//                           reservedSize: width * 0.085,
//                           getTitlesWidget: (value, _) {
//                             final index = (value / intervalVal).round();
//                             if (index >= 0 && index < yAxisLabels.length) {
//                               return MyManropeText(
//                                 text: yAxisLabels[index],
//                                 fontSize: width * 0.03,
//                                 fontWeight: FontWeight.w500,
//                               );
//                             }
//                             return const SizedBox.shrink();
//                           },
//                           interval: intervalVal,
//                         ),
//                       ),
//                       bottomTitles: AxisTitles(
//                         sideTitles: SideTitles(
//                           showTitles: true,
//                           getTitlesWidget: (value, _) {
//                             final index = value.toInt();
//                             if (index < bottomTitles.length) {
//                               return Padding(
//                                 padding: EdgeInsets.only(top: height * 0.01),
//                                 child: Transform.rotate(
//                                   angle: -0.5, // 🔥 Rotate around -30 degrees (in radians)
//                                   child: MyManropeText(
//                                     text: bottomTitles[index],
//                                     fontSize: width * 0.029,
//                                     fontWeight: FontWeight.w500,
//                                   ),
//                                 ),
//                               );
//                             }
//                             return const SizedBox.shrink();
//                           },
//                         ),
//                       ),
//                       topTitles: const AxisTitles(
//                         sideTitles: SideTitles(showTitles: false),
//                       ),
//                       rightTitles: const AxisTitles(
//                         sideTitles: SideTitles(showTitles: false),
//                       ),
//                     ),
//                     borderData: FlBorderData(show: false),
//                     barGroups: List.generate(
//                       barValues.length,
//                           (index) => BarChartGroupData(
//                         x: index,
//                         barRods: [
//                           BarChartRodData(
//                             toY: barValues[index],
//                             width: width * 0.055,
//                             borderRadius: const BorderRadius.only(
//                               topLeft: Radius.circular(6),
//                               topRight: Radius.circular(6),
//                             ),
//                             color: AppColor.primaryColor3,
//                             backDrawRodData: BackgroundBarChartRodData(
//                               show: true,
//                               toY: maxY.toDouble(),
//                               color: Colors.grey.shade200,
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       );
//     });
//   }
// }

// class StepCounterGraph extends StatelessWidget {
//   StepCounterGraph({super.key});
//   final double maxY = 12500;
//   final double intervalVal = 2500;
//   final List<String> yAxisLabels = ['0', '2.5k', '5k', '7.5k', '10k', '12.5k'];
//   final List<String> bottomTitles = [
//     '10 jan',
//     '11 jan',
//     '12 jan',
//     '13 jan',
//     '14 jan',
//     '15 jan',
//     '16 jan'
//   ];
//   final List<double> barValues = [4500, 3000, 6500, 4800, 7800, 0, 0];
//   final double highlightY = 8000;
//   final StepCounterController controller = Get.put(StepCounterController());
//
//   @override
//   Widget build(BuildContext context) {
//     final height = MediaQuery.of(context).size.height;
//     final width = MediaQuery.of(context).size.width;
//
//     return Padding(
//       padding: EdgeInsets.symmetric(
//           horizontal: width * 0.05, vertical: height * 0.02),
//       child: Container(
//         padding: EdgeInsets.symmetric(
//             horizontal: width * 0.035, vertical: height * 0.02),
//         decoration: BoxDecoration(
//           color: Colors.white,
//           boxShadow: [
//             BoxShadow(
//               color: Colors.black.withOpacity(0.08),
//               blurRadius: 6,
//             ),
//           ],
//           borderRadius: BorderRadius.circular(8),
//         ),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             // Header Section
//             Row(
//               children: [
//                 MyManropeText(
//                   text: "My Steps Summary",
//                   color: AppColor.primaryColor1,
//                   fontWeight: FontWeight.w900,
//                   fontSize: AppSizer.fontSize14,
//                 ),
//                 const Spacer(),
//                 InkWell(
//                   onTap: () => controller.selectWeek(context),
//                   child: Container(
//                     padding: EdgeInsets.symmetric(
//                         horizontal: width * .01, vertical: height * .01),
//                     decoration: BoxDecoration(
//                       color: AppColor.cardBackGroundBlueColor,
//                       borderRadius: BorderRadius.circular(6),
//                     ),
//                     child: Row(
//                       children: [
//                         SizedBox(width: width * 0.01),
//                         SvgPicture.asset(
//                           AppSvg.calenderIcon,
//                           width: width * 0.045,
//                         ),
//                         SizedBox(width: width * 0.02),
//                         MyManropeText(
//                           text: "Select Week",
//                           color: AppColor.selectDateCalendarFontColor,
//                           height: width * 0.004,
//                           fontWeight: FontWeight.w700,
//                           fontSize: AppSizer.fontSize12,
//                         ),
//                         SizedBox(width: width * 0.01),
//                       ],
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//
//             SizedBox(height: height * 0.015),
//             // Today and Total
//             Container(
//               padding: EdgeInsets.symmetric(
//                   horizontal: width * 0.05, vertical: height * 0.015),
//               decoration: BoxDecoration(
//                   color: AppColor.primaryColor1,
//                   borderRadius: BorderRadius.circular(width * 0.02)),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       MyManropeText(
//                         text: "TODAY",
//                         color: AppColor.white,
//                         fontSize: width * 0.038,
//                       ),
//                       MyManropeText(
//                         text: "8000",
//                         color: AppColor.white,
//                         fontSize: width * 0.042,
//                         fontWeight: FontWeight.w700,
//                       )
//                     ],
//                   ),
//                   SizedBox(height: height * 0.005),
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       MyManropeText(
//                         text: "15 SEP 2025, THU",
//                         color: AppColor.white,
//                         fontSize: width * 0.042,
//                         fontWeight: FontWeight.w700,
//                       ),
//                       MyManropeText(
//                         text: "TOTAL",
//                         color: AppColor.white,
//                         fontSize: width * 0.03,
//                       )
//                     ],
//                   )
//                 ],
//               ),
//             ),
//             SizedBox(height: height * 0.035),
//             // Bar Chart
//             AspectRatio(
//               aspectRatio: 1.6,
//               child: BarChart(
//                 BarChartData(
//                   maxY: maxY,
//                   alignment: BarChartAlignment.spaceAround,
//                   gridData: FlGridData(
//                     show: true,
//                     horizontalInterval: intervalVal,
//                     getDrawingHorizontalLine: (value) {
//                       if (value == highlightY) {
//                         return FlLine(
//                           color: AppColor.primaryColor3,
//                           strokeWidth: 2,
//                           dashArray: [5, 5],
//                         );
//                       }
//                       return FlLine(
//                         color: Colors.grey.shade200,
//                         strokeWidth: 1,
//                       );
//                     },
//                   ),
//                   titlesData: FlTitlesData(
//                     leftTitles: AxisTitles(
//                       sideTitles: SideTitles(
//                         showTitles: true,
//                         reservedSize: width * 0.085,
//                         getTitlesWidget: (value, _) {
//                           final index = (value / intervalVal).round();
//                           return MyManropeText(
//                             text: yAxisLabels[index],
//                             fontSize: width * 0.03,
//                             fontWeight: FontWeight.w500,
//                           );
//                         },
//                         interval: intervalVal,
//                       ),
//                     ),
//                     bottomTitles: AxisTitles(
//                       sideTitles: SideTitles(
//                         showTitles: true,
//                         getTitlesWidget: (value, _) {
//                           final index = value.toInt();
//                           if (index < bottomTitles.length) {
//                             return Padding(
//                                 padding: EdgeInsets.only(top: height * 0.01),
//                                 child: MyManropeText(
//                                     text: bottomTitles[index],
//                                     fontSize: width * 0.03,
//                                     fontWeight: FontWeight.w500));
//                           }
//                           return const SizedBox.shrink();
//                         },
//                       ),
//                     ),
//                     topTitles: const AxisTitles(
//                       sideTitles: SideTitles(showTitles: false),
//                     ),
//                     rightTitles: const AxisTitles(
//                       sideTitles: SideTitles(showTitles: false),
//                     ),
//                   ),
//                   borderData: FlBorderData(
//                     show: false,
//                   ),
//                   barGroups: List.generate(
//                     barValues.length,
//                     (index) => BarChartGroupData(
//                       x: index,
//                       barRods: [
//                         BarChartRodData(
//                           toY: barValues[index],
//                           width: width * 0.055,
//                           borderRadius: const BorderRadius.only(
//                             topLeft: Radius.circular(6),
//                             topRight: Radius.circular(6),
//                           ),
//                           color: AppColor.primaryColor3,
//                           backDrawRodData: BackgroundBarChartRodData(
//                             show: true,
//                             toY: maxY,
//                             color: Colors.grey.shade200,
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
