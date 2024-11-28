import 'package:desa/features/progress/controllers/water_intake_graph_controller.dart';
import 'package:desa/utils/constants/app_colors.dart';
import 'package:desa/utils/constants/app_sizer.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class WaterSummaryChart extends StatelessWidget {
  const WaterSummaryChart({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final controller = WaterIntakeGraphController.intance;
    final chartConfig = controller.waterIntake.chartConfig;
    final yAxisLabels = generateYAxisLabels(
      double.parse(chartConfig!.maxY.toString()),
      double.parse(chartConfig.interval.toString()),
    );

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 10),
      child: AspectRatio(
        aspectRatio: 1.3,
        child: BarChart(
          BarChartData(
            alignment: BarChartAlignment.spaceAround,
            maxY: double.parse(chartConfig!.maxY.toString()),
            backgroundColor: AppColor.cardBackGroundBlueColor.withOpacity(0.4),
            barTouchData: BarTouchData(enabled: false),
            titlesData: FlTitlesData(
              rightTitles: const AxisTitles(
                sideTitles: SideTitles(showTitles: false),
              ),
              leftTitles: AxisTitles(
                sideTitles: SideTitles(
                  showTitles: true,
                  reservedSize: width * 0.14,
                  interval: double.parse(chartConfig.interval.toString()),
                  getTitlesWidget: (value, meta) {
                    final int intValue = value.toInt();
                    return (intValue % chartConfig.interval! == 0 &&
                            intValue <= chartConfig.maxY!)
                        ? buildText(
                            yAxisLabels[intValue ~/ chartConfig.interval!])
                        : Container();
                  },
                ),
              ),
              topTitles: const AxisTitles(
                sideTitles: SideTitles(showTitles: false),
              ),
              bottomTitles: AxisTitles(
                sideTitles: SideTitles(
                  showTitles: true,
                  getTitlesWidget: (value, meta) {
                    final index = value.toInt();
                    return index >= 0 && index < chartConfig.data!.length
                        ? buildBelowText(chartConfig.data![index].day!)
                        : Container();
                  },
                ),
              ),
            ),
            gridData: FlGridData(
              show: true,
              horizontalInterval: double.parse(chartConfig.interval.toString()),
            ),
            borderData: FlBorderData(
              show: true,
              border: Border.all(
                width: 2,
                color: AppColor.cardBackGroundBlueColor.withOpacity(0.2),
              ),
            ),
            barGroups: List.generate(
              chartConfig.data!.length,
              (index) => makeGroupData(
                index,
                double.parse(chartConfig.data![index].totalMl.toString()),
              ),
            ),
          ),
        ),
      ),
    );
  }

  BarChartGroupData makeGroupData(int x, double y) {
    return BarChartGroupData(
      x: x,
      barRods: [
        BarChartRodData(
          toY: y,
          color: AppColor.primaryColor3,
          width: 26,
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(4),
            topRight: Radius.circular(4),
          ),
        ),
      ],
    );
  }

  Widget buildText(String text) {
    return Text(
      text,
      style: GoogleFonts.inter(
        fontSize: AppSizer.fontSize12,
        color: AppColor.bodyTextColor.withOpacity(0.6),
        fontWeight: FontWeight.bold,
      ),
    );
  }

  Widget buildBelowText(String text) {
    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: Text(
        text,
        style: GoogleFonts.inter(
          fontSize: AppSizer.fontSize12,
          color: AppColor.bodyTextColor.withOpacity(0.6),
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  // Helper method to generate Y-axis labels
  List<String> generateYAxisLabels(double maxY, double interval) {
    List<String> labels = [];
    for (double i = 0; i <= maxY; i += interval) {
      labels.add('${i / 1000} L'); // Convert to "L" format
    }
    return labels;
  }
}


// // class ChartConfig {
// //   final double maxY;
// //   final double interval;
// //   final List<double> dataPoints;
// //   final Map<int, String> yAxisLabels;
// //   final Map<int, String> xAxisLabels;

// //   ChartConfig({
// //     required this.maxY,
// //     required this.interval,
// //     required this.dataPoints,
// //     required this.yAxisLabels,
// //     required this.xAxisLabels,
// //   });
// // }

// class WaterSummaryChart extends StatelessWidget {
//   const WaterSummaryChart({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final width = MediaQuery.sizeOf(context).width;
//     final controller = WaterIntakeGraphController.intance;
//     final chartConfig = controller.waterIntake.chartConfig;

//     // // Define chart configuration
//     // final chartConfig = ChartConfig(
//     //   maxY: 1500,
//     //   interval: 250,
//     //   dataPoints: [150, 500, 700, 1000, 600, 200, 600],
//     //   yAxisLabels: {
//     //     0: "0 L",
//     //     250: "0.25 L",
//     //     500: "0.5 L",
//     //     750: "0.75 L",
//     //     1000: "1 L",
//     //     1250: "1.25 L",
//     //     1500: "1.5 L",
//     //   },
//     //   xAxisLabels: {
//     //     0: 'Sun',
//     //     1: 'Mon',
//     //     2: 'Tue',
//     //     3: 'Wed',
//     //     4: 'Thu',
//     //     5: 'Fri',
//     //     6: 'Sat',
//     //   },
//     // );

//     final yAxisLabels = generateYAxisLabels(
//       double.parse(chartConfig!.maxY.toString()),
//       double.parse(chartConfig.interval.toString()),
//     );

//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 10),
//       child: AspectRatio(
//         aspectRatio: 1.3,
//         child: BarChart(
//           BarChartData(
//             alignment: BarChartAlignment.spaceAround,
//             maxY: double.parse(chartConfig!.maxY.toString()),
//             backgroundColor: AppColor.cardBackGroundBlueColor.withOpacity(0.4),
//             barTouchData: BarTouchData(enabled: false),
//             titlesData: FlTitlesData(
//               rightTitles: const AxisTitles(
//                 sideTitles: SideTitles(showTitles: false),
//               ),
//               leftTitles: AxisTitles(
//                 sideTitles: SideTitles(
//                   showTitles: true,
//                   reservedSize: width * 0.14,
//                   interval: double.parse(chartConfig.interval.toString()),
//                   getTitlesWidget: (value, meta) {
//                     final int intValue = value.toInt();
//                     return (intValue % chartConfig.interval! == 0 &&
//                             intValue <= chartConfig.maxY!)
//                         ? buildText(
//                             yAxisLabels[intValue ~/ chartConfig.interval!])
//                         : Container();
//                     // return chartConfig.yAxisLabels.containsKey(value.toInt())
//                     //     ? buildText(chartConfig.yAxisLabels[value.toInt()]!)
//                     //     : Container();
//                   },
//                 ),
//               ),
//               topTitles: const AxisTitles(
//                 sideTitles: SideTitles(showTitles: false),
//               ),
//               bottomTitles: AxisTitles(
//                 sideTitles: SideTitles(
//                   showTitles: true,
//                   getTitlesWidget: (value, meta) {
//                     final index = value.toInt();
//                     return index >= 0 && index < chartConfig.data!.length
//                         ? buildBelowText(chartConfig.data![index].day!)
//                         : Container();
//                     // //     print(value);
//                     // return chartConfig.xAxisLabels.containsKey(value.toInt())
//                     //     ? buildBelowText(
//                     //         chartConfig.xAxisLabels[value.toInt()]!)
//                     //     : Container();
//                   },
//                 ),
//               ),
//             ),
//             gridData: FlGridData(
//               show: true,
//               horizontalInterval: double.parse(chartConfig.interval.toString()),
//             ),
//             borderData: FlBorderData(
//               show: true,
//               border: Border.all(
//                 width: 2,
//                 color: AppColor.cardBackGroundBlueColor.withOpacity(0.2),
//               ),
//             ),
//             barGroups: List.generate(
//               chartConfig.data!.length,
//               (index) => makeGroupData(
//                 index,
//                 double.parse(chartConfig.data![index].totalMl.toString()),
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   BarChartGroupData makeGroupData(int x, double y) {
//     return BarChartGroupData(
//       x: x,
//       barRods: [
//         BarChartRodData(
//           toY: y,
//           color: AppColor.primaryColor3,
//           width: 26,
//           borderRadius: const BorderRadius.only(
//             topLeft: Radius.circular(4),
//             topRight: Radius.circular(4),
//           ),
//         ),
//       ],
//     );
//   }

//   Widget buildText(String text) {
//     return Text(
//       text,
//       style: GoogleFonts.inter(
//         fontSize: AppSizer.fontSize12,
//         color: AppColor.bodyTextColor.withOpacity(0.6),
//         fontWeight: FontWeight.bold,
//       ),
//     );
//   }

//   Widget buildBelowText(String text) {
//     return Padding(
//       padding: const EdgeInsets.only(top: 8),
//       child: Text(
//         text,
//         style: GoogleFonts.inter(
//           fontSize: AppSizer.fontSize12,
//           color: AppColor.bodyTextColor.withOpacity(0.6),
//           fontWeight: FontWeight.bold,
//         ),
//       ),
//     );
//   }

//   // Helper method to generate Y-axis labels
//   List<String> generateYAxisLabels(double maxY, double interval) {
//     List<String> labels = [];
//     for (double i = 0; i <= maxY; i += interval) {
//       labels.add('${i / 1000} L'); // Convert to "L" format
//     }
//     return labels;
//   }
// }

