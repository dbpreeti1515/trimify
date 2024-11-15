import 'package:desa/utils/constants/app_colors.dart';
import 'package:desa/utils/constants/app_sizer.dart';
import 'package:desa/utils/network/network_controller.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

class WaterSummaryChart extends StatelessWidget {
  const WaterSummaryChart({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 10),
      child: AspectRatio(
        aspectRatio: 1.3,
        child: BarChart(
          BarChartData(
            alignment: BarChartAlignment.spaceAround,
            maxY: 1250,
            backgroundColor: AppColor.cardBackGroundBlueColor.withOpacity(0.4),
            barTouchData: BarTouchData(enabled: false),
            titlesData: FlTitlesData(
              rightTitles: AxisTitles(
                sideTitles: SideTitles(
                  showTitles: false,
                  interval: 250,
                  getTitlesWidget: (value, meta) {
                    return Text('${value.toInt()}');
                  },
                ),
              ),
              leftTitles: AxisTitles(
                sideTitles: SideTitles(
                  showTitles: true,
                  reservedSize: width * 0.14,
                  interval: 250, // Controls spacing between Y-axis labels
                  getTitlesWidget: (value, meta) {
                    // Customize Y-axis labels based on the value
                    if (value == 0) return buildText("0 L");
                    if (value == 250) return buildText('0.25 L');
                    if (value == 500) return buildText('0.5 L');
                    if (value == 750) return buildText('0.75 L');
                    if (value == 1000) return buildText('1 L');
                    if (value == 1250) return buildText('1.2 L');
                    return Container(); // Hide other labels if not needed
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
                    switch (value.toInt()) {
                      case 0:
                        return buildBelowText('8 AM');
                      case 1:
                        return buildBelowText('12 AM');
                      case 2:
                        return buildBelowText('4 AM');
                      case 3:
                        return buildBelowText('8 AM');
                      case 4:
                        return buildBelowText('12 AM');
                    }
                    return buildBelowText('');
                  },
                ),
              ),
            ),
            gridData: const FlGridData(
              show: true,
              horizontalInterval: 250,
            ),
            borderData: FlBorderData(
              show: true,
              border: Border.all(
                width: 2,
                color: AppColor.cardBackGroundBlueColor.withOpacity(0.2),
              ),
            ),
            barGroups: [
              makeGroupData(0, 150),
              makeGroupData(1, 500),
              makeGroupData(2, 700),
              makeGroupData(3, 1000),
              makeGroupData(4, 600),
            ],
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
}
