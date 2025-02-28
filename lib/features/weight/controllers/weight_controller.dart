import 'package:desa/data/datasources/remote/api_call_handler.dart';
import 'package:desa/features/water/controllers/water_intake_controller.dart';
import 'package:desa/features/water/controllers/water_intake_graph_controller.dart';
import 'package:desa/features/water/models/water_goal_model.dart';
import 'package:desa/features/weight/controllers/weight_graph_controller.dart';
import 'package:desa/features/weight/repositories/weight_repository.dart';
import 'package:desa/utils/components/snackbar/app_snackbar.dart';
import 'package:desa/utils/extensions/extensions.dart';
import 'package:desa/utils/helper/flutter_ruler_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class WeightController extends GetxController {
  static WeightController get intance => Get.find();

  // -- Variables
  final _repo = WeightRepository();
  final apiCallHandler = ApiCallHandler();
  final rulerPickerController = RulerPickerController();
  final Rx<WaterGoalModel> _waterGoal = WaterGoalModel().obs;
  final _isSummaryLoading = false.obs;
  final _isRecordingWeight = false.obs;
  final _weightRecordErrorMessage = "".obs;
  final _summaryError = "".obs;

  RxDouble currentValue = 60.0.obs;
  RxList<RulerRange> ranges = const [
    RulerRange(begin: 0, end: 300, scale: 0.1),
  ].obs;

  // -- Getter
  WaterGoalModel get waterGoal => _waterGoal.value;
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
    final data = WaterGoalModel.fromJson(response);
    _waterGoal.value = data;
    _waterGoal.refresh();
  }

  void resetWeightGoal() {
    _waterGoal.value = WaterGoalModel();
    _weightRecordErrorMessage.value = "";
  }

  void onValueChanged(double value) {
    currentValue.value = value;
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

      // -- Build Body
      final body = {"weight": currentValue.value.toString(), "unit": "kg"};

      // -- Main API Handler
      await apiCallHandler.apiHandler(
        context: context,
        apiCall: () => _repo.recordWeight(body),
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
}
