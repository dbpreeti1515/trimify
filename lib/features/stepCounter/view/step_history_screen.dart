import 'package:desa/utils/constants/app_colors.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import '../controller/step_history_controller.dart';

class StepHistoryScreen extends StatelessWidget {
  const StepHistoryScreen({super.key});

  StepHistoryController get controller => Get.put(StepHistoryController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F2F7), // iOS System Grey 6
      appBar: AppBar(
        backgroundColor: const Color(0xFFF2F2F7),
        elevation: 0,
        leading: IconButton(
          icon: Container(
            padding: const EdgeInsets.all(8),
            decoration: const BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.arrow_back_ios_new,
                color: AppColor.primaryColor1, size: 20),
          ),
          onPressed: () => context.pop(),
        ),
        title: const Text(
          "History",
          style: TextStyle(
              color: Colors.black, fontWeight: FontWeight.bold, fontSize: 18),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: _buildSegmentedPicker(),
            ),
            const SizedBox(height: 20),
            _buildSummaryHeader(),
            _buildChartSection(),
            //  _buildTrendSection(),
            const SizedBox(height: 20),
            _buildHighlightsSection(),
            const SizedBox(height: 50),
          ],
        ),
      ),
    );
  }

  Widget _buildSegmentedPicker() {
    return Obx(() => Container(
          padding: const EdgeInsets.all(2),
          decoration: BoxDecoration(
            color: Colors.grey[300],
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            children: StepPeriod.values.map((period) {
              bool isSelected = controller.selectedPeriod.value == period;
              return Expanded(
                child: GestureDetector(
                  onTap: () => controller.changePeriod(period),
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 6),
                    decoration: BoxDecoration(
                      color: isSelected ? Colors.white : Colors.transparent,
                      borderRadius: BorderRadius.circular(6),
                      boxShadow: isSelected
                          ? [
                              BoxShadow(
                                color: Colors.black.withAlpha(25),
                                blurRadius: 4,
                                offset: const Offset(0, 2),
                              )
                            ]
                          : [],
                    ),
                    child: Center(
                      child: Text(
                        _getPeriodShortLabel(period),
                        style: TextStyle(
                          color: Colors.black,
                          fontWeight:
                              isSelected ? FontWeight.bold : FontWeight.w400,
                          fontSize: 13,
                        ),
                      ),
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ));
  }

  String _getPeriodShortLabel(StepPeriod period) {
    switch (period) {
      case StepPeriod.day:
        return "D";
      case StepPeriod.week:
        return "W";
      case StepPeriod.month:
        return "M";
      case StepPeriod.sixMonth:
        return "6M";
      case StepPeriod.year:
        return "Y";
    }
  }

  Widget _buildSummaryHeader() {
    return Container(
      color: Colors.white,
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Obx(() => Text(
                controller.selectedPeriod.value == StepPeriod.day
                    ? "TOTAL"
                    : "AVERAGE",
                style: const TextStyle(
                    color: Colors.grey,
                    fontSize: 13,
                    fontWeight: FontWeight.bold),
              )),
          const SizedBox(height: 4),
          Obx(() => Row(
                crossAxisAlignment: CrossAxisAlignment.baseline,
                textBaseline: TextBaseline.alphabetic,
                children: [
                  Text(
                    controller.selectedPeriod.value == StepPeriod.day
                        ? controller.totalSteps.value.toString()
                        : controller.averageSteps.value.toString(),
                    style: const TextStyle(
                        fontSize: 34, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(width: 6),
                  const Text(
                    "steps",
                    style: TextStyle(color: Colors.grey, fontSize: 18),
                  ),
                ],
              )),
          Obx(() => Text(
                controller.dateRangeString.value,
                style: const TextStyle(color: Colors.grey, fontSize: 14),
              )),
          const SizedBox(height: 10),
        ],
      ),
    );
  }

  Widget _buildChartSection() {
    return Container(
      color: Colors.white,
      height: 300,
      width: double.infinity,
      padding: const EdgeInsets.only(top: 20, left: 10),
      child: Obx(() {
        if (controller.isLoading.value) {
          return const Center(
              child: CircularProgressIndicator(color: AppColor.primaryColor1));
        }
        if (controller.stepsData.isEmpty) {
          return const Center(child: Text("No data available"));
        }

        return BarChart(
          BarChartData(
            alignment: BarChartAlignment.spaceAround,
            maxY: _getMaxSteps() * 1.5,
            barTouchData: BarTouchData(
              enabled: true,
              touchTooltipData: BarTouchTooltipData(
                tooltipBgColor: AppColor.primaryColor1.withAlpha(230),
                getTooltipItem: (group, groupIndex, rod, rodIndex) {
                  return BarTooltipItem(
                    '${controller.stepsData[groupIndex]['steps']} steps',
                    const TextStyle(
                        color: Colors.white, fontWeight: FontWeight.bold),
                  );
                },
              ),
            ),
            titlesData: FlTitlesData(
              show: true,
              bottomTitles: AxisTitles(
                sideTitles: SideTitles(
                  showTitles: true,
                  getTitlesWidget: (value, meta) {
                    int index = value.toInt();
                    if (index >= 0 && index < controller.stepsData.length) {
                      int interval = _getLabelInterval();
                      if (index % interval == 0) {
                        return Padding(
                          padding: const EdgeInsets.only(top: 8.0),
                          child: Text(
                            controller.stepsData[index]['label'],
                            style: const TextStyle(
                                fontSize: 10, color: Colors.grey),
                          ),
                        );
                      }
                    }
                    return const SizedBox();
                  },
                ),
              ),
              leftTitles:
                  const AxisTitles(sideTitles: SideTitles(showTitles: false)),
              topTitles:
                  const AxisTitles(sideTitles: SideTitles(showTitles: false)),
              rightTitles: AxisTitles(
                sideTitles: SideTitles(
                  showTitles: true,
                  reservedSize: 40,
                  getTitlesWidget: (value, meta) {
                    if (value == meta.max || value == 0) {
                      return const SizedBox();
                    }
                    return Text(
                      value.toInt().toString(),
                      style: const TextStyle(color: Colors.grey, fontSize: 10),
                    );
                  },
                ),
              ),
            ),
            gridData: FlGridData(
              show: true,
              drawVerticalLine: true,
              checkToShowHorizontalLine: (value) =>
                  value % (_getMaxSteps() ~/ 3) == 0,
              getDrawingHorizontalLine: (value) =>
                  FlLine(color: Colors.grey[200]!, strokeWidth: 1),
              getDrawingVerticalLine: (value) => FlLine(
                color: Colors.grey[200]!,
                strokeWidth: 1,
                dashArray: [5, 5],
              ),
            ),
            borderData: FlBorderData(show: false),
            barGroups: controller.stepsData.map((data) {
              return BarChartGroupData(
                x: data['index'].toInt(),
                barRods: [
                  BarChartRodData(
                    toY: data['steps'].toDouble(),
                    color: AppColor.primaryColor1, // iOS Health Orange
                    width: _getBarWidth(),
                    borderRadius:
                        const BorderRadius.vertical(top: Radius.circular(4)),
                  ),
                ],
              );
            }).toList(),
          ),
        );
      }),
    );
  }

  double _getMaxSteps() {
    double max = 0;
    for (var d in controller.stepsData) {
      if (d['steps'] > max) max = d['steps'].toDouble();
    }
    return max == 0 ? 1000 : max;
  }

  int _getLabelInterval() {
    switch (controller.selectedPeriod.value) {
      case StepPeriod.day:
        return 6;
      case StepPeriod.week:
        return 1;
      case StepPeriod.month:
        return 7;
      case StepPeriod.sixMonth:
        return 1;
      case StepPeriod.year:
        return 3;
    }
  }

  double _getBarWidth() {
    switch (controller.selectedPeriod.value) {
      case StepPeriod.day:
        return 4;
      case StepPeriod.week:
        return 25;
      case StepPeriod.month:
        return 8;
      case StepPeriod.sixMonth:
        return 30;
      case StepPeriod.year:
        return 20;
    }
  }

  Widget _buildTrendSection() {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[300]!),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Text("Trend",
              style: TextStyle(color: Colors.grey, fontSize: 16)),
          Text("Unavailable",
              style: TextStyle(color: Colors.grey[400], fontSize: 16)),
        ],
      ),
    );
  }

  Widget _buildHighlightsSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Highlights",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              //  TextButton(onPressed: () {}, child: const Text("Show All")),
            ],
          ),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.all(16),
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withAlpha(12),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                )
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Row(
                  children: [
                    Icon(Icons.local_fire_department,
                        color: Color(0xFFFF5200), size: 20),
                    SizedBox(width: 4),
                    Text(
                      "Steps",
                      style: TextStyle(
                          color: Color(0xFFFF5200),
                          fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Obx(() => Text(
                      "You walked an average of ${controller.averageSteps.value} steps a day over the last ${controller.stepsData.length} ${controller.selectedPeriod.value.name} units.",
                      style: const TextStyle(
                          fontSize: 16, fontWeight: FontWeight.w500),
                    )),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
