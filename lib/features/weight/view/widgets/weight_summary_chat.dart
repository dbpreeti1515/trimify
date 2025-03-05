import 'package:desa/features/weight/controllers/weight_graph_controller.dart';
import 'package:desa/features/weight/models/weight_record_graph_model.dart';
import 'package:desa/utils/constants/app_colors.dart';
import 'package:desa/utils/constants/app_sizer.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class WeightSummaryChat extends StatelessWidget {
  const WeightSummaryChat({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = WeightGraphController.intance;
    final chartConfig = controller.weightSummary.chartConfig;
    final width = MediaQuery.sizeOf(context).width;

    List<Color> gradientColors = [
      AppColor.primaryColor3,
      AppColor.primaryColor5,
    ];

    print('#########');
    print(chartConfig!.maxY!.toDouble());
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: width * 0.02),
      child: AspectRatio(
        aspectRatio: 1.3,
        child: LineChart(
          LineChartData(
            minX: 0,
            maxX: 6,
            minY: 0,
            maxY: chartConfig.maxY!.toDouble(),
            borderData: FlBorderData(show: false),
            backgroundColor: AppColor.cardBackGroundBlueColor.withOpacity(0.4),
            gridData: FlGridData(
              show: true,
              // horizontalInterval: 14,
              horizontalInterval: chartConfig.interval!.toDouble(),
              verticalInterval: 1,
            ),
            titlesData: FlTitlesData(
              show: true,
              rightTitles: const AxisTitles(
                sideTitles: SideTitles(showTitles: false),
              ),
              topTitles: const AxisTitles(
                sideTitles: SideTitles(showTitles: false),
              ),
              bottomTitles: AxisTitles(
                sideTitles: SideTitles(
                  showTitles: true,
                  reservedSize: width * 0.1,
                  interval: 1,
                  getTitlesWidget: (value, meta) => bottomTitleWidgets(
                    value,
                    meta,
                    chartConfig.data!,
                  ),
                ),
              ),
              leftTitles: AxisTitles(
                sideTitles: SideTitles(
                  showTitles: true,
                  interval: chartConfig.interval!.toDouble(),
                  getTitlesWidget: (value, meta) {
                    final int intValue = value.toInt();
                    return (intValue % chartConfig.interval! == 0 ||
                            intValue == chartConfig.maxY!)
                        ? leftTitleWidgets(value, meta)
                        : Container();

                    // return (intValue % chartConfig.interval! == 0 &&
                    //         intValue <= chartConfig.maxY!)
                    //     ? leftTitleWidgets(value, meta)
                    //     : Container();
                  },
                  reservedSize: width * 0.14,
                ),
              ),
            ),
            lineBarsData: [
              LineChartBarData(
                spots: chartConfig.data!
                    .asMap()
                    .entries
                    .map((entry) => FlSpot(
                          entry.key.toDouble(),
                          entry.value.weight!.toDouble(),
                        ))
                    .toList(),
                isCurved: false,
                gradient: LinearGradient(colors: gradientColors),
                barWidth: 2,
                isStrokeCapRound: true,
                dotData: const FlDotData(show: true),
                belowBarData: BarAreaData(
                  show: true,
                  gradient: LinearGradient(
                    colors: gradientColors
                        .map((color) => color.withOpacity(0.3))
                        .toList(),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget bottomTitleWidgets(
      double value, TitleMeta meta, List<WeightData> data) {
    var style = GoogleFonts.inter(
      fontSize: AppSizer.fontSize12,
      color: AppColor.bodyTextColor.withOpacity(0.6),
      fontWeight: FontWeight.bold,
    );
    if (value >= 0 && value < data.length) {
      // return SideTitleWidget(
      //   meta: meta,
      //   child: Text(data[value.toInt()].day!.substring(0, 1), style: style),
      // );
      return SideTitleWidget(
        axisSide: meta.axisSide, // Pass axisSide instead
        child: Text(data[value.toInt()].day!.substring(0, 1), style: style),
      );
    }
    return Container();
  }

  Widget leftTitleWidgets(double value, TitleMeta meta) {
    var style = GoogleFonts.inter(
      fontSize: AppSizer.fontSize12,
      color: AppColor.bodyTextColor.withOpacity(0.6),
      fontWeight: FontWeight.bold,
    );
    return Text('${value.toInt()} kg', style: style);
  }
}
