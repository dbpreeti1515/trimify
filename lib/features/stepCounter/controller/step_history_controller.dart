import 'package:get/get.dart';
import 'package:health/health.dart';
import 'package:intl/intl.dart';
import '../services/health_service.dart';

enum StepPeriod { day, week, month, sixMonth, year }

class StepHistoryController extends GetxController {
  final HealthService _healthService = HealthService();

  var selectedPeriod = StepPeriod.day.obs;
  var isLoading = false.obs;
  var stepsData = <Map<String, dynamic>>[].obs;
  var totalSteps = 0.obs;
  var averageSteps = 0.obs;
  var dateRangeString = "".obs;

  @override
  void onInit() {
    super.onInit();
    fetchHistoryData();
  }

  void changePeriod(StepPeriod period) {
    selectedPeriod.value = period;
    fetchHistoryData();
  }

  Future<void> fetchHistoryData() async {
    isLoading.value = true;
    stepsData.clear();
    totalSteps.value = 0;
    averageSteps.value = 0;

    final now = DateTime.now();

    try {
      switch (selectedPeriod.value) {
        case StepPeriod.day:
          final start = DateTime(now.year, now.month, now.day);
          await _fetchHourlyData(start, now);
          dateRangeString.value = DateFormat('d MMMM yyyy').format(now);
          break;
        case StepPeriod.week:
          final start = now.subtract(const Duration(days: 6));
          final normalizedStart = DateTime(start.year, start.month, start.day);
          await _fetchDailyData(normalizedStart, now);
          dateRangeString.value =
              "${DateFormat('d').format(normalizedStart)} - ${DateFormat('d MMM yyyy').format(now)}";
          break;
        case StepPeriod.month:
          final start = now.subtract(const Duration(days: 29));
          final normalizedStart = DateTime(start.year, start.month, start.day);
          await _fetchDailyData(normalizedStart, now);
          dateRangeString.value =
              "${DateFormat('d MMM').format(normalizedStart)} - ${DateFormat('d MMM yyyy').format(now)}";
          break;
        case StepPeriod.sixMonth:
          final start = DateTime(now.year, now.month - 5, 1);
          await _fetchMonthlyData(start, now);
          dateRangeString.value =
              "${DateFormat('MMM yyyy').format(start)} - ${DateFormat('MMM yyyy').format(now)}";
          break;
        case StepPeriod.year:
          final start = DateTime(now.year - 1, now.month + 1, 1);
          await _fetchMonthlyData(start, now);
          dateRangeString.value =
              "${DateFormat('MMM yyyy').format(start)} - ${DateFormat('MMM yyyy').format(now)}";
          break;
      }

      // Calculate total steps for the period
      int sum = 0;
      for (var item in stepsData) {
        sum += (item['steps'] as int);
      }
      totalSteps.value = sum;

      if (stepsData.isNotEmpty) {
        averageSteps.value = sum ~/ stepsData.length;
      }
    } catch (e) {
      // Log error internally
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> _fetchHourlyData(DateTime start, DateTime end) async {
    final dataPoints = await _healthService.getStepsIntervalData(start, end);

    Map<int, int> hourlySteps = {};
    for (int i = 0; i < 24; i++) {
      hourlySteps[i] = 0;
    }

    for (var point in dataPoints) {
      if (point.value is NumericHealthValue) {
        final hour = point.dateFrom.hour;
        hourlySteps[hour] = (hourlySteps[hour] ?? 0) +
            (point.value as NumericHealthValue).numericValue.toInt();
      }
    }

    for (int i = 0; i < 24; i++) {
      stepsData.add({
        'label': _getHourlyLabel(i),
        'steps': hourlySteps[i],
        'index': i.toDouble(),
      });
    }
  }

  String _getHourlyLabel(int hour) {
    if (hour == 0) return "12 AM";
    if (hour == 12) return "12 PM";
    if (hour > 12) return "${hour - 12} PM";
    return "$hour AM";
  }

  Future<void> _fetchDailyData(DateTime start, DateTime end) async {
    int days = end.difference(start).inDays + 1;
    for (int i = 0; i < days; i++) {
      DateTime dayStart = start.add(Duration(days: i));
      DateTime dayEnd =
          DateTime(dayStart.year, dayStart.month, dayStart.day, 23, 59, 59);
      if (dayEnd.isAfter(end)) dayEnd = end;

      int steps = await _healthService.getIntervalSteps(dayStart, dayEnd);

      stepsData.add({
        'label': _getDailyLabel(dayStart),
        'day': DateFormat('E').format(dayStart),
        'steps': steps,
        'index': i.toDouble(),
      });
    }
  }

  String _getDailyLabel(DateTime date) {
    if (selectedPeriod.value == StepPeriod.week) {
      return DateFormat('E').format(date)[0]; // S, M, T, W, T, F, S
    }
    return DateFormat('dd/MM').format(date);
  }

  Future<void> _fetchMonthlyData(DateTime start, DateTime end) async {
    DateTime current = DateTime(start.year, start.month, 1);
    int index = 0;
    while (current.isBefore(end)) {
      DateTime monthStart = current;
      DateTime monthEnd =
          DateTime(current.year, current.month + 1, 0, 23, 59, 59);
      if (monthEnd.isAfter(end)) monthEnd = end;

      int steps = await _healthService.getIntervalSteps(monthStart, monthEnd);

      stepsData.add({
        'label': DateFormat('MMM').format(monthStart)[0],
        'steps': steps,
        'index': index.toDouble(),
      });

      current = DateTime(current.year, current.month + 1, 1);
      index++;
    }
  }
}
