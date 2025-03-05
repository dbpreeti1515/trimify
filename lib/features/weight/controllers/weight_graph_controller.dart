import 'package:desa/data/datasources/remote/api_call_handler.dart';
import 'package:desa/features/authentication/controllers/auth_controller.dart';
import 'package:desa/features/water/controllers/water_intake_graph_controller.dart';
import 'package:desa/features/weight/models/weight_record_graph_model.dart';
import 'package:desa/features/weight/repositories/weight_repository.dart';
import 'package:desa/utils/components/snackbar/app_snackbar.dart';
import 'package:desa/utils/datePicker/date_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class WeightGraphController extends GetxController {
  static WeightGraphController get intance => Get.find();
  @override
  void onInit() {
    setInitialWeek(DateTime.now());
    Get.put(WaterIntakeGraphController());
    super.onInit();
  }
  // -- Variables
  final _repo = WeightRepository();
  final user = AuthController.instance.user;
  final apiCallHandler = ApiCallHandler();
  final Rx<WeightRecordGraphModel> _weightSummary =
      WeightRecordGraphModel().obs;
  final _isLoading = false.obs;
  final _erroMessage = "".obs;
  final _weekStartDate = "".obs;
  final _weekEndDate = "".obs;
  // -- Getter
  WeightRecordGraphModel get weightSummary => _weightSummary.value;

  bool get isLoading => _isLoading.value;

  String get errorMessage => _erroMessage.value;

  String get weekStartDate => _weekStartDate.value;

  String get weekEndDate => _weekEndDate.value;

  // -- Helper Functions
  void setWeightSummary(Map<String, dynamic> response) {
    final data = WeightRecordGraphModel.fromJson(response);
    _weightSummary.value = data;
    _weightSummary.refresh();
  }

  void setInitialWeek(DateTime date) {
    final DateTime startOfWeek = date;
    final DateTime endOfWeek = date.add(const Duration(days: 6));
    _weekStartDate.value = startOfWeek.toLocal().toString().split(" ")[0];
    _weekEndDate.value = endOfWeek.toLocal().toString().split(" ")[0];

    print("@@@@@@@@@@@@@@");
    print("Week Start Date: ${_weekStartDate.value}");
    print("Week End Date: ${_weekEndDate.value}");
  }

  void selectWeek(BuildContext context) async {
    try {
      final DateTime firstBlockDate = parseDateTime(user.createdAt!);
      final DateTime? pickedDate = await showAppDatePicker(
        context: context,
        initialDate: DateTime.now(),
        firstDate: firstBlockDate,
        lastDate: DateTime.now(),
        builder: (BuildContext context, Widget? child) {
          return Theme(
            data: ThemeData.light().copyWith(
              colorScheme: const ColorScheme.light(
                primary: Colors.blue,
                onPrimary: Colors.white,
                onSurface: Colors.black,
              ),
              dialogBackgroundColor: Colors.white,
            ),
            child: child!,
          );
        },
      );

      if (pickedDate != null) {
        // Calculate the week range starting from the picked date
        final DateTime startOfWeek = pickedDate;

        // Block selection of weeks that start before the allowed date
        if (startOfWeek.isBefore(firstBlockDate)) {
          AppSnackBar.showToast(
              message:
                  "Selected week starts before allowed date. Please pick another week.");
          return;
        }
        setInitialWeek(pickedDate);
        fetchWeightSummary(context);
      }
    } catch (e, s) {
      print("Error $e -- StackTrace $s");
    }
  }

  DateTime parseDateTime(String createTime) {
    // Parse the provided string into a DateTime object
    DateTime parsedDate = DateTime.parse(createTime);

    // Return a DateTime with the desired format
    return DateTime(parsedDate.year, parsedDate.month, parsedDate.day);
  }

  // -- API Functions
  Future<void> fetchWeightSummary(BuildContext context) async {
    if (_weekStartDate.value == "") {
      AppSnackBar.showToast(message: "Please Select Week First");
      return;
    }
    final body = {
      "first_date": _weekStartDate.value,
      "last_date": _weekEndDate.value,
    };
    await apiCallHandler.apiHandler(
      context: context,
      apiCall: () => _repo.weightSummaryGraph(body),
      onSuccess: (result) => setWeightSummary(result),
      errorMessage: _erroMessage,
      isLoading: _isLoading,
    );
  }
}
