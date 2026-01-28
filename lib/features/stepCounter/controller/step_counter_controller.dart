import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

import '../../../data/datasources/remote/network_api_service.dart';
import '../../../utils/components/snackbar/app_snackbar.dart';
import '../../../utils/datePicker/date_picker.dart';
import '../model/step_graph_model.dart';
import '../repository/step_counter_repository.dart';
class StepCounterController extends GetxController {
  @override
  void onInit() {
    super.onInit();
    selectedDate.value = DateTime.now();
    todayDate.value = DateTime.now();
    generateDefaultGraph(); // Default graph before API
    fetchGraphData();
  }

  var graphDataFromBackend = Rx<GraphData?>(null);
  var isGraphLoading = false.obs;
  var graphErrorMessage = ''.obs;

  var selectedDate = DateTime.now().obs; // Currently selected date
  var todayDate = DateTime.now().obs; // Currently selected date

  // Default values
  var maxY = 6000.obs;
  var intervalVal = 1000.0.obs;
  var bottomTitles = <String>[].obs;
  var barValues = <double>[].obs;

  void generateDefaultGraph() {
    maxY.value = 6000;
    intervalVal.value = (maxY.value / 6).toDouble();

    bottomTitles.value = List.generate(7, (index) {
      final date = selectedDate.value.add(Duration(days: index));
      return "${date.day.toString().padLeft(2, '0')} ${_monthShortName(date.month)}";
    });

    barValues.value = List.filled(7, 0);
  }

  Future<void> fetchGraphData() async {
    graphErrorMessage.value = '';
    graphDataFromBackend.value = null;

    try {
      isGraphLoading.value = true;

      MapSS queryParams = {
        "date": _formatDate(selectedDate.value),
        "todayDate": _formatDate(todayDate.value),
      };

      final ResponseType response =
      await StepCounterRepository().getGraphData(queryParams);

      if (response.isNotEmpty && response["status"] == "success") {
        final graphResponse = GraphResponse.fromJson(response);

        if (graphResponse.data != null) {
          graphDataFromBackend.value = graphResponse.data;

          // Update maxY and interval
          maxY.value = int.tryParse(graphResponse.data!.targetSteps) ?? 6000;
          intervalVal.value = (maxY.value / 6).toDouble();

          // Bottom titles from API or fallback
          bottomTitles.value = List.generate(7, (index) {
            if (index < graphResponse.data!.graph.length) {
              return graphResponse.data!.graph[index].date;
            }
            final date = selectedDate.value.add(Duration(days: index));
            return "${date.day.toString().padLeft(2, '0')} ${_monthShortName(date.month)}";
          });
          barValues.value = List.generate(7, (index) {
            if (index < graphResponse.data!.graph.length) {
              return double.tryParse(graphResponse.data!.graph[index].steps) ?? 0.0;
            }
            return 0.0;
          });

        }
      } else {
        AppSnackBar.showToast(
            message: response["message"] ?? "Failed to fetch graph data");
        generateDefaultGraph(); // fallback to default
      }
    } catch (e) {
      graphErrorMessage.value = '${e.toString()} Please try again later.';
      print('❌ [Backend Error] Failed to fetch graph: $e');
      generateDefaultGraph(); // fallback
    } finally {
      isGraphLoading.value = false;
    }
  }

  void selectWeek(BuildContext context) async {
    try {
      final DateTime oneYearAgo = DateTime(
          DateTime.now().year - 1, DateTime.now().month, DateTime.now().day);

      final DateTime? pickedDate = await showAppDatePicker(
        context: context,
        initialDate: selectedDate.value,
        firstDate: oneYearAgo,
        lastDate: DateTime.now(),
      );

      if (pickedDate != null) {
        selectedDate.value = pickedDate;
        generateDefaultGraph(); // update bottom titles & steps
        fetchGraphData(); // fetch new graph for selected week
      }
    } catch (e, s) {
      print("Error $e -- StackTrace $s");
    }
  }

  String _formatDate(DateTime date) =>
      "${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}";

  String _monthShortName(int month) {
    const names = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
    ];
    return names[month - 1];
  }
}

// class StepCounterController extends GetxController {
//   @override
//   void onInit() {
//     super.onInit();
//     fetchGraphData();
//   }
//
//   var graphDataFromBackend = Rx<GraphData?>(null);
//   var isGraphLoading = false.obs;
//   var graphErrorMessage = ''.obs;
//
//   Future<void> fetchGraphData() async {
//     graphErrorMessage.value = '';
//     graphDataFromBackend.value = null;
//
//     try {
//       isGraphLoading.value = true;
//
//       MapSS queryParams = {"date": "2025-09-29"};
//
//       final ResponseType response =
//           await StepCounterRepository().getGraphData(queryParams);
//
//       if (response.isNotEmpty && response["status"] == "success") {
//         final graphResponse = GraphResponse.fromJson(response);
//
//         if (graphResponse.data != null) {
//           graphDataFromBackend.value = graphResponse.data;
//           print(
//               "✅ [Backend] Graph fetched: ${graphResponse.data!.graph.length} items");
//           print("🎯 Target Steps: ${graphResponse.data!.targetSteps}");
//           print("📈 Max Steps: ${graphResponse.data!.maxSteps}");
//         }
//       } else {
//         AppSnackBar.showToast(
//             message: response["message"] ?? "Failed to fetch graph data");
//       }
//
//       return null; // ✅ Return null if no graph data
//     } catch (e) {
//       graphErrorMessage.value = '${e.toString()} Please try again later.';
//       print('❌ [Backend Error] Failed to fetch graph: $e');
//     } finally {
//       isGraphLoading.value = false;
//     }
//   }
//
//   void setInitialWeek(DateTime date) {
//     final DateTime startOfWeek = date;
//     final DateTime endOfWeek = date.add(const Duration(days: 6));
//   }
//
//   void selectWeek(BuildContext context) async {
//     try {
//       // final DateTime firstBlockDate = parseDateTime(user.createdAt!);
//       final DateTime oneYearAgo = DateTime(
//           DateTime.now().year - 1, DateTime.now().month, DateTime.now().day);
//       final DateTime firstBlockDate =
//           parseDateTime(oneYearAgo.toIso8601String());
//
//       final DateTime? pickedDate = await showAppDatePicker(
//         context: context,
//         initialDate: DateTime.now(),
//         firstDate: firstBlockDate,
//         lastDate: DateTime.now(),
//         builder: (BuildContext context, Widget? child) {
//           return Theme(
//             data: ThemeData.light().copyWith(
//               colorScheme: const ColorScheme.light(
//                 primary: Colors.blue,
//                 onPrimary: Colors.white,
//                 onSurface: Colors.black,
//               ),
//               dialogBackgroundColor: Colors.white,
//             ),
//             child: child!,
//           );
//         },
//       );
//
//       if (pickedDate != null) {
//         // Calculate the week range starting from the picked date
//         final DateTime startOfWeek = pickedDate;
//
//         // Block selection of weeks that start before the allowed date
//         if (startOfWeek.isBefore(firstBlockDate)) {
//           AppSnackBar.showToast(
//               message:
//                   "Selected week starts before allowed date. Please pick another week.");
//           return;
//         }
//         setInitialWeek(pickedDate);
//       }
//     } catch (e, s) {
//       print("Error $e -- StackTrace $s");
//     }
//   }
//
//   DateTime parseDateTime(String createTime) {
//     // Parse the provided string into a DateTime object
//     DateTime parsedDate = DateTime.parse(createTime);
//
//     // Return a DateTime with the desired format
//     return DateTime(parsedDate.year, parsedDate.month, parsedDate.day);
//   }
//
// // -- API Functions
// }
