import 'package:desa/data/datasources/remote/api_call_handler.dart';
import 'package:desa/data/datasources/remote/network_api_service.dart';
import 'package:desa/data/services/setTimeZone.dart';
import 'package:desa/features/authentication/repositories/auth_repo.dart';
import 'package:desa/features/water/controllers/water_intake_controller.dart';
import 'package:desa/features/water/controllers/water_intake_graph_controller.dart';
import 'package:desa/features/weight/controllers/weight_graph_controller.dart';
import 'package:desa/features/weight/models/weight_today_List_model.dart';
import 'package:desa/features/weight/repositories/weight_repository.dart';
import 'package:desa/utils/components/snackbar/app_snackbar.dart';
import 'package:desa/utils/constants/enum.dart';
import 'package:desa/utils/extensions/extensions.dart';
import 'package:desa/utils/helper/flutter_ruler_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class WeightController extends GetxController {
  static WeightController get intance => Get.find();

  // -- Variables
  final _repo = WeightRepository();
  final apiCallHandler = ApiCallHandler();
  final rulerPickerController = RulerPickerController();
  final Rx<WeightDataListModel> _waterGoal = WeightDataListModel().obs;
  final _isSummaryLoading = false.obs;
  final _isRecordingWeight = false.obs;
  final _weightRecordErrorMessage = "".obs;
  final _summaryError = "".obs;

  RxDouble currentValue = 60.0.obs;
  RxList<RulerRange> ranges = const [
    RulerRange(begin: 0, end: 300, scale: 0.1),
  ].obs;

  // -- Getter
  WeightDataListModel get waterGoal => _waterGoal.value;

  bool get isSummaryLoading => _isSummaryLoading.value;

  bool get isRecordingWeight => _isRecordingWeight.value;

  String get weightRecordErrorMessage => _weightRecordErrorMessage.value;

  String get summaryError => _summaryError.value;

  @override
  void onInit() {
    rulerPickerController.value = currentValue.value;
    super.onInit();
  }

  // ** Helper Functions
  void setWeightRecord(Map<String, dynamic> response) {
    final data = WeightDataListModel.fromJson(response);
    _waterGoal.value = data;
    _waterGoal.refresh();
  }

  void resetWeightGoal() {
    _waterGoal.value = WeightDataListModel();
    _weightRecordErrorMessage.value = "";
  }

  double previousValue = 0.0; // Store the last valid value

  void onValueChanged(double value) {
    // if ((value - currentValue.value).abs() >= 1.0) {
    // }
    // print(value);
    // double roundedValue =
    //     double.parse(value.toStringAsFixed(1)); // Round to 1 decimal place
    //
    // if (roundedValue % 0.5 == 0 && roundedValue != currentValue.value) {
    //   HapticFeedback.lightImpact(); // Vibrate only for valid steps
    // }
    double roundedValue =
        (value * 10).roundToDouble() / 10; // Round to 1 decimal place

    if ((roundedValue - previousValue).abs() == 0.1) {
      HapticFeedback
          .lightImpact(); // Vibrate only if the change is exactly ±0.1
      print("Vibrated at: $roundedValue kg");
    }

    previousValue = roundedValue; // Update previous value
    currentValue.value = value;
    // print("#######");
    // print(currentValue.value);
  }

  // -- Refresh All the controllers
  void refershAllData(BuildContext context) {
    fetchWeightSummary(context);
    WaterIntakeController.intance.fetchWaterGoal(context);
    WaterIntakeGraphController.intance.fetchWaterIntake(context);
  }

  // -- Update the Weight Summary Record And Graph
  Future<void> updateRemaningSection(BuildContext context) async {
    // final waterIntakeController = WaterIntakeController.intance;
    // waterIntakeController.addNewRecord(int.parse(ml));
    final graphController = WeightGraphController.intance;
    Future.wait([
      graphController.fetchWeightSummary(context),
      fetchWeightSummary(context),
    ]);
  }

  // ** API Functions
  // -- Fetch the Weight Summary
  Future<void> fetchWeightSummary(BuildContext context) async {
    try {
      await apiCallHandler.apiHandler(
        context: context,
        isLoading: _isSummaryLoading,
        apiCall: () => _repo.weightSummary(),
        onSuccess: (result) => setWeightRecord(result),
        errorMessage: _summaryError,
      );
    } catch (e, s) {
      "Error $e StackTrace $s".log();
    }
  }

  // -- Record Weight
  Future<void> recordWeight(BuildContext context) async {
    try {
      if (currentValue.value == 0.0) {
        AppSnackBar.showToast(message: "Invalid Selection");
        return;
      }
      SetTimeZone().sendCurrentTimezone(context);
      // -- Build Body
      final body = {"weight": currentValue.value.toString(), "unit": "kg"};

      // MapSS quary = {"createdDate": DateTime.now().toIso8601String()};

      // -- Main API Handler
      await apiCallHandler.apiHandler(
        context: context,
        apiCall: () => _repo.recordWeight(
          body,
        ),
        onSuccess: (result) => setWeightRecord(result),
        errorMessage: _weightRecordErrorMessage,
        isLoading: _isRecordingWeight,
      );

      // -- Add The New Water Record
      await updateRemaningSection(context);
    } catch (e, s) {
      "Error $e StackTrace $s".log();
    }
  }

  final _authRepo = AuthRepo();

}
