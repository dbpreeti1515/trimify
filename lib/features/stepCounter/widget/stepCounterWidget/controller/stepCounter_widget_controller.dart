import 'dart:async';
import 'package:flutter/material.dart';

import 'package:get/get.dart';
// import 'package:path_provider/path_provider.dart' as path_provider;
import 'package:pedometer/pedometer.dart';
import 'package:hive/hive.dart';
import '../../../../../data/datasources/remote/network_api_service.dart'
    show ResponseType, MapSS;
import '../../../../../utils/components/snackbar/app_snackbar.dart'
    show AppSnackBar;
import '../../../model/steps_model.dart';
import '../../../repository/step_counter_repository.dart';
import 'package:permission_handler/permission_handler.dart';

class StepCounterWidgetController extends GetxController
    with WidgetsBindingObserver {
  RxInt steps = 0.obs;
  RxDouble progress = 0.0.obs;
  RxInt targetSteps = 6000.obs;

  late Stream<StepCount> _stepStream;
  late Stream<PedestrianStatus> _statusStream;

  // 🚶 Activity status ("walking", "running", "stopped")
  RxString activityStatus = "Stopped".obs;

  final Box<int> _stepsBox = Hive.box<int>('dailySteps');
  final Box<int> _baselineBox = Hive.box<int>('baselineSteps');
  final Box<int> _targetBox = Hive.box<int>('targetSteps');

  DateTime? _testDate;

  String _getTodayKey() {
    final now = _testDate ?? DateTime.now();
    return "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}";
  }

  @override
  void onInit() {
    super.onInit();
    WidgetsBinding.instance.addObserver(this);
    loadSavedTarget();
    loadSavedSteps();
    // initStepCounter();
    // initStatusStream(); // ✅ Added pedestrian status listener
    requestPermission();
  }

  @override
  void onClose() {
    WidgetsBinding.instance.removeObserver(this);
    super.onClose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      print("🔄 [Step Counter] App resumed, re-checking permissions...");
      requestPermission();
    }
  }

  RxBool isPermissionDenied = false.obs;
  bool _isRequestingPermission = false;
  bool _isFirstCheck = true; // Flag to allow the first auto-request

  // =============================
  // 🎯 Target Steps
  // =============================

  Future<void> requestPermission({bool isManual = false}) async {
    if (_isRequestingPermission) return;
    _isRequestingPermission = true;

    try {
      print("📍 [Step Counter] Checking permissions (Manual: $isManual)...");

      // Check current status
      PermissionStatus status = await Permission.activityRecognition.status;

      if (status.isGranted) {
        print("✅ [Step Counter] Permission already granted");
        isPermissionDenied.value = false;
        initStepCounter();
        initStatusStream();
        return;
      }

      // If we are here, permission is NOT granted
      isPermissionDenied.value = true;

      if (status.isPermanentlyDenied) {
        print("❌ [Step Counter] Permission permanently denied");
        if (isManual) {
          openAppSettings();
        }
        return;
      }

      // 🛑 CRITICAL: If it's an automatic check (not manual), and it's already denied,
      // do NOT show the popup again UNLESS it's the first time the app is opening.
      // This stops the "repeatedly" loop on resumed, but allows the first-time prompt.
      if (!isManual && !_isFirstCheck) {
        print(
            "ℹ️ [Step Counter] Status is Denied. Skipping auto-prompt to prevent loop.");
        return;
      }

      // Mark first check as done
      _isFirstCheck = false;

      // Only show system request dialog for Physical Activity
      print("📡 [Step Counter] Requesting Physical Activity Permission...");
      PermissionStatus result = await Permission.activityRecognition.request();

      if (result.isGranted) {
        print("✅ [Step Counter] Permission Granted after request");
        isPermissionDenied.value = false;
        initStepCounter();
        initStatusStream();
      } else {
        print("❌ [Step Counter] Permission Denied after request");
        isPermissionDenied.value = true;
        if (result.isPermanentlyDenied && isManual) {
          openAppSettings();
        }
      }
    } finally {
      _isRequestingPermission = false;
    }
  }

  void openSettings() {
    openAppSettings();
  }

  void loadSavedTarget() async {
    final todayKey = _getTodayKey();
    try {
      int? targetStep = _targetBox.get("currentTarget");
      if (targetStep == null) {
        print("🌐 No local target, fetching from backend...");
        await fetchStepsFromBackendForToday(todayKey);
      } else {
        targetSteps.value = targetStep;
      }
    } catch (e) {
      print("❌ loadSavedTarget Error: $e");
    }
  }

  void saveTarget(int newTarget) {
    targetSteps.value = newTarget;
    _targetBox.put('currentTarget', newTarget);
    print("📈 [Target Updated] New target: $newTarget");
  }

  // =============================
  // 📡 Backend
  // =============================

  var todayStepsFromBackend = Rx<StepData?>(null);
  var isStepsLoading = false.obs;
  var stepsErrorMessage = ''.obs;

  Future<int> fetchStepsFromBackendForToday(String todayKey) async {
    stepsErrorMessage.value = '';
    todayStepsFromBackend.value = null;
    try {
      isStepsLoading.value = true;
      MapSS queryParams = {"date": todayKey};
      final ResponseType response =
          await StepCounterRepository().getStepsForDate(queryParams);

      if (response.isNotEmpty && response["status"] == "success") {
        final stepDataModel = StepDataModel.fromJson(response);
        todayStepsFromBackend.value = stepDataModel.data;

        if (stepDataModel.data != null) {
          _stepsBox.put(todayKey, stepDataModel.data!.steps);
          targetSteps.value =
              int.parse(stepDataModel.data?.targetSteps ?? "6000");
          print("✅ [Backend] Steps fetched: ${stepDataModel.data!.steps}");
          return stepDataModel.data!.steps;
        }
      } else {
        AppSnackBar.showToast(message: response["message"]);
      }

      return 0;
    } catch (e) {
      stepsErrorMessage.value = '$e Please try again later.';
      print('❌ [Backend Error] $e');
      return 0;
    } finally {
      isStepsLoading.value = false;
    }
  }

  Future<void> sendStepsToBackend(int todaySteps) async {
    try {
      print("🌐 [Backend] Sending $todaySteps steps...");

      MapSS body = {
        "steps": todaySteps.toString(),
        "date": _getTodayKey(),
        "targetSteps": targetSteps.value.toString()
      };

      final response = await StepCounterRepository().sendSteps(body);

      if (response["status"] == "success") {
        print("✅ [Backend] Sent $todaySteps steps");

        // Auto-increase target if reached
        if (todaySteps >= targetSteps.value) {
          final newTarget = (targetSteps.value * 1.4).toInt();
          saveTarget(newTarget);
        }
      } else {
        print("⚠️ [Backend] Failed: ${response["message"]}");
      }
    } catch (e) {
      print("❌ [Backend Error] $e");
    }
  }

  // =============================
  // 🦶 Step Counting
  // =============================

  void loadSavedSteps() async {
    final todayKey = _getTodayKey();
    int? savedSteps = _stepsBox.get(todayKey);

    if (savedSteps == null) {
      print("🌐 No local steps, fetching from backend...");
      savedSteps = await fetchStepsFromBackendForToday(todayKey);
      savedSteps ??= 0;
      _stepsBox.put(todayKey, savedSteps);
    } else {
      print("📦 Found local data: $savedSteps for $todayKey");
    }

    steps.value = savedSteps;
    progress.value = savedSteps / targetSteps.value;

    sendStepsToBackend(savedSteps);
    _cleanupOldData();
  }

  void initStepCounter() {
    _stepStream = Pedometer.stepCountStream;
    int? lastRawSteps;

    print("📡 [Step Counter] Initializing Pedometer stream...");

    _stepStream.listen((StepCount event) {
      final todayKey = _getTodayKey();
      final currentRaw = event.steps;

      print("🦶 [Step Counter] Event Received! Raw Steps: $currentRaw");

      // First reading of this session
      if (lastRawSteps == null) {
        lastRawSteps = currentRaw;
        print("🆕 [Step Counter] Session baseline set to: $currentRaw");

        // If it's the first time today, also initialize baseline box
        if (!_baselineBox.containsKey(todayKey)) {
          _baselineBox.put(todayKey, currentRaw);
        }
        return;
      }

      int delta = currentRaw - lastRawSteps!;

      // Handle sensor resets (e.g., phone reboot)
      if (delta < 0) {
        print(
            "🔄 [Step Counter] Sensor reset or negative delta detected. Resetting baseline.");
        lastRawSteps = currentRaw;
        return;
      }

      if (delta > 0) {
        steps.value += delta;
        _stepsBox.put(todayKey, steps.value);
        progress.value =
            (targetSteps.value > 0) ? steps.value / targetSteps.value : 0.0;

        print(
            "👣 [Step Counter] Increment: +$delta | Day Total: ${steps.value}");

        // Sync with backend every few steps (simplified update logic)
        sendStepsToBackend(steps.value);
      }

      lastRawSteps = currentRaw;
    }).onError((error) {
      print("❌ [Step Counter Error] Stream Error: $error");
      AppSnackBar.showToast(message: "Step Counter Error: $error");
    });
  }

  // void initStepCounter() {
  //   _stepStream = Pedometer.stepCountStream;
  //   int lastSentSteps = 0;

  //   _stepStream.listen((StepCount event) {
  //     final todayKey = _getTodayKey();
  //     final rawSteps = event.steps;

  //     int baseline = _baselineBox.get(todayKey) ?? -1;
  //     int todaySteps = _stepsBox.get(todayKey, defaultValue: 0) ?? 0;

  //     if (baseline == -1) {
  //       baseline = rawSteps;
  //     } else {
  //       int delta = rawSteps - baseline;
  //       if (delta < 0) {
  //         baseline = rawSteps;
  //         delta = 0;
  //       }
  //       baseline = rawSteps;
  //       todaySteps += delta;
  //     }

  //     _baselineBox.put(todayKey, baseline);
  //     _stepsBox.put(todayKey, todaySteps);

  //     steps.value = todaySteps;
  //     progress.value = todaySteps / targetSteps.value;

  //     if (todaySteps - lastSentSteps >= 100) {
  //       sendStepsToBackend(todaySteps);
  //       lastSentSteps = todaySteps;
  //     }

  //     print(
  //         "✅ [Steps Updated] Today: $todaySteps | Baseline: $baseline | Raw: $rawSteps | Status: ${activityStatus.value}");
  //   }).onError((error) {
  //     print("❌ [Step Counter Error] $error");
  //     // Check for specific error messages like "Step counter sensor not found"
  //   });
  // }

  // =============================
  // 🚶 Pedestrian Status
  // =============================

  void initStatusStream() {
    _statusStream = Pedometer.pedestrianStatusStream;

    _statusStream.listen((PedestrianStatus event) {
      activityStatus.value = event.status; // "walking", "running", "stopped"
      print("🚶 Status: ${event.status}");
    }).onError((error) {
      print("❌ [Status Error] $error");
      activityStatus.value = "Error";
    });
  }

  // =============================
  // 🗑️ Helpers
  // =============================

  void _cleanupOldData() {
    final allKeys = _stepsBox.keys.cast<String>().toList();
    allKeys.sort();

    if (allKeys.length > 5) {
      final keysToRemove = allKeys.sublist(0, allKeys.length - 5);
      for (var key in keysToRemove) {
        _stepsBox.delete(key);
        _baselineBox.delete(key);
        print("🗑️ Removed old data for $key");
      }
    }
  }

  void clearAllData() {
    _stepsBox.clear();
    _baselineBox.clear();
    _targetBox.clear();
    steps.value = 0;
    progress.value = 0.0;
    saveTarget(6000);
    print("🗑️ Cleared all data");
  }

  // =============================
  // ⏭️ Simulation
  // =============================

  void simulateNextDay() {
    _testDate = (_testDate ?? DateTime.now()).add(const Duration(days: 1));
    print("⏭️ Simulated day: ${_getTodayKey()}");
    loadSavedSteps();
  }

  void resetSimulation() {
    _testDate = null;
    loadSavedSteps();
    print("🔄 Reset to real current day");
  }
}

// class StepCounterWidgetController extends GetxController {
//   RxInt steps = 0.obs;
//   RxDouble progress = 0.0.obs;
//   RxInt targetSteps = 6000.obs; // Start with 6000 dynamically
//
//   late Stream<StepCount> _stepStream;
//   RxString activityStatus = "Stopped".obs; // "Walking", "Running", "Stopped"
//
//
//   List x  = [];
//   List y = [];
//   final Box<int> _stepsBox = Hive.box<int>('dailySteps');
//   final Box<int> _baselineBox = Hive.box<int>('baselineSteps');
//   final Box<int> _targetBox = Hive.box<int>('targetSteps'); // Store current target
//
//   DateTime? _testDate;
//
//   String _getTodayKey() {
//
//     // x.assignAll(items)
//     final now = _testDate ?? DateTime.now();
//     return "${now.year}-${now.month}-${now.day}";
//   }
//
//   @override
//   void onInit() {
//     super.onInit();
//     loadSavedTarget();
//     loadSavedSteps();
//     initStepCounter();
//   }
//
//   void loadSavedTarget() async{
//
//     final todayKey = _getTodayKey();
//     try
//     {
//       int? targetStep = _targetBox.get("currentTarget");
//       if ( targetStep == null) {
//         print("🌐 [loadSavedSteps] No local data, fetching from backend for $targetStep...");
//         await fetchStepsFromBackendForToday(todayKey);
//
//       } else {
//         targetSteps.value = targetStep;
//       }
//
//     }catch(e){
//       print(e);
//     }
//
//
//     // final savedTarget = _targetBox.get('currentTarget', defaultValue: 6000);
//     // targetSteps.value = savedTarget!;
//     // print("🎯 [Target Loaded] Current target: ${targetSteps.value}");
//   }
//
//   void saveTarget(int newTarget) {
//     targetSteps.value = newTarget;
//     _targetBox.put('currentTarget', newTarget);
//     print("📈 [Target Updated] New target: $newTarget");
//   }
//
// // Inside StepCounterWidgetController
//
//   var todayStepsFromBackend = Rx<StepData?>(null);
//   var isStepsLoading = false.obs;
//   var stepsErrorMessage = ''.obs;
//
//   Future<int> fetchStepsFromBackendForToday(String todayKey) async {
//     print(todayKey);
//     print("!!!!!!!!!!!!");
//     stepsErrorMessage.value = '';
//     todayStepsFromBackend.value = null;
//     try {
//       isStepsLoading.value = true;
//       MapSS queryParams = {"date": todayKey};
//       final ResponseType response =
//           await StepCounterRepository().getStepsForDate(queryParams);
//       if (response.isNotEmpty && response["status"] == "success") {
//         final stepDataModel = StepDataModel.fromJson(response);
//         todayStepsFromBackend.value = stepDataModel.data;
//         if (stepDataModel.data != null) {
//           _stepsBox.put(todayKey, stepDataModel.data!.steps);
//           print("✅ [Backend] Steps fetched: ${stepDataModel.data!.steps}");
//
//           targetSteps.value = int.parse(stepDataModel.data?.targetSteps??"6000");
//
//           return stepDataModel.data!.steps; // ✅ Must return int
//         }
//       } else {
//         AppSnackBar.showToast(message: response["message"]);
//       }
//
//       return 0; // ✅ Return 0 if no steps
//     } catch (e) {
//       stepsErrorMessage.value = '${e.toString()} Please try again later.';
//       print('❌ [Backend Error] Failed to fetch steps: $e');
//       return 0; // ✅ Return 0 on error
//     } finally {
//       isStepsLoading.value = false;
//     }
//   }
//
//   void loadSavedSteps() async {
//     final todayKey = _getTodayKey();
//
//
//     // final savedTarget = _targetBox.get('currentTarget');
//     // targetSteps.value = savedTarget!;
//     // print("🎯 [Target Loaded] Current target: ${targetSteps.value}");
//
//
//     // Try to get steps from Hive first
//     int? savedSteps = _stepsBox.get(todayKey);
//
//     if (savedSteps == null) {
//       // No data in Hive, try to load from backend
//       print("🌐 [loadSavedSteps] No local data, fetching from backend for $todayKey...");
//       savedSteps = await fetchStepsFromBackendForToday(todayKey);
//
//       // If backend returns null, assign 0
//       savedSteps ??= 0;
//
//       // Save it to Hive
//       _stepsBox.put(todayKey, savedSteps);
//       print(
//           "💾 [loadSavedSteps] Saved steps from backend: $savedSteps for $todayKey");
//     } else {
//       print("📦 [loadSavedSteps] Found local data: $savedSteps for $todayKey");
//     }
//
//     steps.value = savedSteps;
//     progress.value = savedSteps / targetSteps.value;
//
//     // Send the steps to backend (optional, maybe to sync)
//     sendStepsToBackend(savedSteps);
//
//     // Cleanup old data
//     _cleanupOldData();
//   }
//
//   Future<void> sendStepsToBackend(int todaySteps) async {
//     try {
//       print("🌐 [Backend] Sending $todaySteps steps...");
//
//       MapSS body = {
//         "steps": todaySteps.toString(),
//         "date": _getTodayKey(),
//         "targetSteps": targetSteps.value.toString()
//       };
//       final response = await StepCounterRepository().sendSteps(body);
//
//       if (response["status"] == "success") {
//         print("✅ [Backend] Successfully sent $todaySteps steps");
//
//         // 🔼 Auto-increase target steps if reached
//         if (todaySteps >= targetSteps.value) {
//           final newTarget = (targetSteps.value * 1.4).toInt(); // 40% increase
//           saveTarget(newTarget);
//         }
//       } else {
//         print("⚠️ [Backend] Failed to send steps: ${response["message"]}");
//       }
//       // print("🌐 [Backend] Sending $todaySteps steps...");
//       // await Future.delayed(const Duration(milliseconds: 500));
//       // print("✅ [Backend] Successfully sent $todaySteps steps");
//       //
//       // // Check if target reached and increase it
//       // if (todaySteps >= targetSteps.value) {
//       //   final newTarget = (targetSteps.value * 1.4).toInt(); // increase 40%
//       //   saveTarget(newTarget);
//       // }
//     } catch (e) {
//       print("❌ [Backend Error] $e");
//     }
//   }
//
//   void initStepCounter() {
//     _stepStream = Pedometer.stepCountStream;
//     int lastSentSteps = 0;
//
//     _stepStream.listen((StepCount event) {
//       final todayKey = _getTodayKey();
//       final rawSteps = event.steps;
//
//       int baseline = _baselineBox.get(todayKey) ?? -1;
//       int todaySteps = _stepsBox.get(todayKey, defaultValue: 0) ?? 0;
//
//       if (baseline == -1) {
//         baseline = rawSteps;
//       } else {
//         int delta = rawSteps - baseline;
//         if (delta < 0) {
//           baseline = rawSteps;
//           delta = 0;
//         }
//         baseline = rawSteps;
//         todaySteps += delta;
//       }
//
//       _baselineBox.put(todayKey, baseline);
//       _stepsBox.put(todayKey, todaySteps);
//
//       _cleanupOldData();
//
//       if (todaySteps - lastSentSteps >= 100) {
//         sendStepsToBackend(todaySteps);
//         lastSentSteps = todaySteps;
//       }
//
//       steps.value = todaySteps;
//       progress.value = todaySteps / targetSteps.value;
//
//       print(
//           "✅ [Steps Updated] Today: $todaySteps | Baseline: $baseline | Raw: $rawSteps | Target: ${targetSteps.value}");
//     }).onError((error) {
//       print("❌ [Step Counter Error] $error");
//     });
//   }
//
//   void _cleanupOldData() {
//     final allKeys = _stepsBox.keys.cast<String>().toList();
//     allKeys.sort((a, b) => a.compareTo(b));
//
//     if (allKeys.length > 5) {
//       final keysToRemove = allKeys.sublist(0, allKeys.length - 5);
//       for (var key in keysToRemove) {
//         _stepsBox.delete(key);
//         _baselineBox.delete(key);
//         print("🗑️ [Cleanup] Removed old data for $key");
//       }
//     }
//   }
//
//   void clearAllData() {
//     try {
//       _stepsBox.clear();
//       _baselineBox.clear();
//       _targetBox.clear(); // ✅ clear target box also
//
//       steps.value = 0;
//       progress.value = 0.0;
//
//       saveTarget(6000); // ✅ reset target to initial
//
//       print("🗑️ [clearAllData] All steps, baseline, and target data cleared");
//     } catch (e) {
//       print("❌ [clearAllData Error] $e");
//     }
//   }
//
//
//   void simulateNextDay() {
//     _testDate = (_testDate ?? DateTime.now()).add(const Duration(days: 1));
//     print("⏭️ [simulateNextDay] New simulated day: ${_getTodayKey()}");
//     loadSavedSteps();
//   }
//
//   void resetSimulation() {
//     _testDate = null;
//     loadSavedSteps();
//     print("🔄 [resetSimulation] Simulation reset to real current day");
//   }
// }

// class StepCounterWidgetController extends GetxController {
//   RxInt steps = 0.obs;
//   RxDouble progress = 0.0.obs;
//
//   final int targetSteps = 12500;
//
//   late Stream<StepCount> _stepStream;
//
//   final Box<int> _stepsBox = Hive.box<int>('dailySteps');
//   final Box<int> _baselineBox = Hive.box<int>('baselineSteps');
//
//   DateTime? _testDate;
//
//   String _getTodayKey() {
//     final now = _testDate ?? DateTime.now();
//     return "${now.year}-${now.month}-${now.day}";
//   }
//
//   @override
//   void onInit() {
//     super.onInit();
//     loadSavedSteps();
//     initStepCounter();
//   }
//
//   void loadSavedSteps() {
//     final todayKey = _getTodayKey();
//
//     // Load saved steps (if any)
//     final savedSteps = _stepsBox.get(todayKey, defaultValue: 0) ?? 0;
//     steps.value = savedSteps;
//     progress.value = savedSteps / targetSteps;
//     sendStepsToBackend(savedSteps);
//     _cleanupOldData();
//
//     print("📦 [loadSavedSteps] Loaded steps: $savedSteps for $todayKey");
//   }
//
//   Future<void> sendStepsToBackend(int todaySteps) async {
//     try {
//       // Replace this with your real API call
//       print("🌐 [Backend] Sending $todaySteps steps...");
//       await Future.delayed(const Duration(milliseconds: 500));
//       print("✅ [Backend] Successfully sent $todaySteps steps");
//     } catch (e) {
//       print("❌ [Backend Error] $e");
//     }
//   }
//
//   void initStepCounter() {
//     _stepStream = Pedometer.stepCountStream;
//     int lastSentSteps = 0;
//
//     _stepStream.listen((StepCount event) {
//       final todayKey = _getTodayKey();
//       final rawSteps = event.steps;
//
//       int baseline = _baselineBox.get(todayKey) ?? -1;
//       int todaySteps = _stepsBox.get(todayKey, defaultValue: 0) ?? 0;
//
//       if (baseline == -1) {
//         // First event today
//         print("🆕 [Baseline Init] baseline=$rawSteps");
//         baseline = rawSteps;
//       } else {
//         int delta = rawSteps - baseline;
//
//         if (delta < 0) {
//           // Sensor reset
//           print("⚠️ [Sensor Reset] Resetting baseline to $rawSteps");
//           baseline = rawSteps;
//           delta = 0;
//         }
//         print(
//             "🧮 [Calc] raw=$rawSteps | baseline(before)=${_baselineBox.get(todayKey)} | delta=$delta | todaySteps(before)=${_stepsBox.get(todayKey)}");
//
//         // ✅ Update baseline BEFORE saving
//         baseline = rawSteps;
//         todaySteps += delta;
//       }
//
//       // Save both
//       _baselineBox.put(todayKey, baseline);
//       _stepsBox.put(todayKey, todaySteps);
//
//       if (todaySteps - lastSentSteps >= 100) {
//         print("📤 Sending steps to backend: $todaySteps (lastSent=$lastSentSteps)");
//         sendStepsToBackend(todaySteps);
//         lastSentSteps = todaySteps; // ✅ Update lastSentSteps to current total
//       }
//
//
//       steps.value = todaySteps;
//       progress.value = todaySteps / targetSteps;
//
//       print(
//           "✅ [Steps Updated] Today: $todaySteps | Baseline: $baseline | Raw: $rawSteps");
//     }).onError((error) {
//       print("❌ [Step Counter Error] $error");
//     });
//   }
//
//   void stopTracking() {
//     print("🛑 [stopTracking] Step tracking stopped (stream can't be paused)");
//   }
//
//
//   void _cleanupOldData() {
//     // Get all stored dates, sort them
//     final allKeys = _stepsBox.keys.cast<String>().toList();
//     allKeys.sort((a, b) => a.compareTo(b)); // Oldest first
//
//     // Keep only last 5 keys
//     if (allKeys.length > 5) {
//       final keysToRemove = allKeys.sublist(0, allKeys.length - 5);
//       for (var key in keysToRemove) {
//         _stepsBox.delete(key);
//         _baselineBox.delete(key);
//         print("🗑️ [Cleanup] Removed old data for $key");
//       }
//     }
//   }
//   void clearAllData() {
//     _stepsBox.clear();
//     _baselineBox.clear();
//     steps.value = 0;
//     progress.value = 0.0;
//     print("🗑️ [clearAllData] All steps and baseline data cleared");
//   }
//
//   void simulateNextDay() {
//     _testDate = (_testDate ?? DateTime.now()).add(const Duration(days: 1));
//     print("⏭️ [simulateNextDay] New simulated day: ${_getTodayKey()}");
//     loadSavedSteps();
//   }
//
//   void resetSimulation() {
//     _testDate = null;
//     loadSavedSteps();
//     print("🔄 [resetSimulation] Simulation reset to real current day");
//   }
// }

// class StepCounterWidgetController extends GetxController {
//   RxInt steps = 0.obs;
//   RxDouble progress = 0.0.obs;
//   RxBool isTracking = true.obs; // ✅ Play/Pause state (observable)
//
//   final int targetSteps = 12500;
//   late Stream<StepCount> _stepStream;
//   StreamSubscription<StepCount>? _stepSubscription; // ✅ To pause/resume stream
//
//   final Box<int> _stepsBox = Hive.box<int>('dailySteps');
//   final Box<int> _baselineBox = Hive.box<int>('baselineSteps');
//   final Box _settingsBox = Hive.box('settingsBox'); // ✅ For play/pause state storage
//
//   DateTime? _testDate;
//   int lastSentSteps = 0; // ✅ Keep track of last sent steps
//
//   String _getTodayKey() {
//     final now = _testDate ?? DateTime.now();
//     return "${now.year}-${now.month}-${now.day}";
//   }
//
//
//   void togglePlayPause() {
//     if (isTracking.value) {
//       pauseTracking();
//     } else {
//       playTracking();
//     }
//   }
//
//   @override
//   void onInit() {
//     super.onInit();
//     loadSavedSteps();
//     loadTrackingState();
//     if (isTracking.value) initStepCounter(); // ✅ Start listening only if tracking is ON
//   }
//
//   void loadSavedSteps() {
//     final todayKey = _getTodayKey();
//
//     final savedSteps = _stepsBox.get(todayKey, defaultValue: 0) ?? 0;
//     steps.value = savedSteps;
//     progress.value = savedSteps / targetSteps;
//
//     print("📦 [loadSavedSteps] Loaded steps: $savedSteps for $todayKey");
//   }
//
//   void loadTrackingState() {
//     final todayKey = _getTodayKey();
//     final savedDate = _settingsBox.get('trackingDate', defaultValue: todayKey);
//
//     if (savedDate != todayKey) {
//       // New day → reset play/pause to default (paused)
//       isTracking.value = false;
//       _settingsBox.put('trackingDate', todayKey);
//       _settingsBox.put('isTracking', false);
//       print("⏸️ [Tracking Reset] New day detected → reset to paused");
//     } else {
//       isTracking.value = _settingsBox.get('isTracking', defaultValue: false);
//       print("🔄 [Tracking State] Restored state: ${isTracking.value}");
//     }
//   }
//
//   Future<void> sendStepsToBackend(int todaySteps) async {
//     try {
//       print("🌐 [Backend] Sending $todaySteps steps...");
//       await Future.delayed(const Duration(milliseconds: 500));
//       print("✅ [Backend] Successfully sent $todaySteps steps");
//     } catch (e) {
//       print("❌ [Backend Error] $e");
//     }
//   }
//
//   void initStepCounter() {
//     _stepStream = Pedometer.stepCountStream;
//
//     // ✅ Make sure we don't duplicate listeners
//     _stepSubscription?.cancel();
//
//     _stepSubscription = _stepStream.listen(
//           (StepCount event) {
//         final todayKey = _getTodayKey();
//         final rawSteps = event.steps;
//
//         int baseline = _baselineBox.get(todayKey) ?? -1;
//         int todaySteps = _stepsBox.get(todayKey, defaultValue: 0) ?? 0;
//
//         if (baseline == -1) {
//           print("🆕 [Baseline Init] baseline=$rawSteps");
//           baseline = rawSteps;
//         } else {
//           int delta = rawSteps - baseline;
//           if (delta < 0) {
//             print("⚠️ [Sensor Reset] Resetting baseline to $rawSteps");
//             baseline = rawSteps;
//             delta = 0;
//           }
//
//           if (isTracking.value) {
//             todaySteps += delta;
//             baseline = rawSteps; // ✅ Update baseline only when tracking
//           } else {
//             print("⏸️ [Paused] Skipping delta. Baseline stays at $baseline");
//             // baseline remains unchanged while paused
//           }
//         }
//
//         _baselineBox.put(todayKey, baseline);
//         _stepsBox.put(todayKey, todaySteps);
//
//         // Send to backend every 100 steps
//         if (todaySteps - lastSentSteps >= 100) {
//           print("📤 Sending steps to backend: $todaySteps (lastSent=$lastSentSteps)");
//           sendStepsToBackend(todaySteps);
//           lastSentSteps = todaySteps;
//         }
//
//         steps.value = todaySteps;
//         progress.value = todaySteps / targetSteps;
//
//         print("✅ [Steps Updated] Today: $todaySteps | Baseline: $baseline | Raw: $rawSteps");
//       },
//       onError: (error) {
//         print("❌ [Step Counter Error] $error");
//       },
//     );
//
//   }
//
//   void playTracking() {
//     if (!isTracking.value) {
//       print("▶️ [Tracking Started]");
//       isTracking.value = true;
//       _settingsBox.put('isTracking', true);
//       initStepCounter();
//     }
//   }
//
//   void pauseTracking() {
//     if (isTracking.value) {
//       print("⏸️ [Tracking Paused]");
//       isTracking.value = false;
//       _settingsBox.put('isTracking', false);
//       _stepSubscription?.cancel(); // ✅ Stop listening
//     }
//   }
//
//   void clearAllData() {
//     _stepsBox.clear();
//     _baselineBox.clear();
//     steps.value = 0;
//     progress.value = 0.0;
//     lastSentSteps = 0;
//     print("🗑️ [clearAllData] All steps and baseline data cleared");
//   }
//
//   void simulateNextDay() {
//     _testDate = (_testDate ?? DateTime.now()).add(const Duration(days: 1));
//     print("⏭️ [simulateNextDay] New simulated day: ${_getTodayKey()}");
//     loadSavedSteps();
//   }
//
//   void resetSimulation() {
//     _testDate = null;
//     loadSavedSteps();
//     print("🔄 [resetSimulation] Simulation reset to real current day");
//   }
// }

//imp
// class StepCounterWidgetController extends GetxController {
//   // Observable variables for UI updates
//   RxInt steps = 0.obs;
//   RxDouble progress = 0.0.obs;
//
//   // The daily step goal
//   final int targetSteps = 12500;
//
//   // Stream subscription to the step counter
//   late Stream<StepCount> _stepStream;
//
//   // Hive boxes for persistent data storage
//   final Box<int> _stepsBox = Hive.box<int>('dailySteps');
//   final Box<int> _baselineBox = Hive.box<int>('baselineSteps');
//
//   // A helper variable for a simulated date for testing purposes
//   DateTime? _testDate;
//
//   // Get the unique key for the current day (or simulated day)
//   String _getTodayKey() {
//     final now = _testDate ?? DateTime.now();
//     final key = "${now.year}-${now.month}-${now.day}";
//     print("📅 [_getTodayKey] Today Key: $key (Simulated? ${_testDate != null})");
//     return key;
//   }
//
//   @override
//   void onInit() {
//     super.onInit();
//     print("🔄 [onInit] Controller initialized");
//     loadSavedSteps();
//     initStepCounter();
//   }
//
//   // Loads the steps saved in Hive for the current day
//   void loadSavedSteps() {
//     final todayKey = _getTodayKey();
//     final savedSteps = _stepsBox.get(todayKey, defaultValue: 0) ?? 0;
//
//     print("📦 [loadSavedSteps] Loaded steps for $todayKey: $savedSteps");
//
//     steps.value = savedSteps;
//     progress.value = savedSteps / targetSteps;
//
//     print("📊 [loadSavedSteps] Progress updated: ${progress.value}");
//   }
//
//   void initStepCounter() {
//     print("🚶 [initStepCounter] Initializing step counter stream...");
//     _stepStream = Pedometer.stepCountStream;
//
//     _stepStream.listen((StepCount event) {
//       final todayKey = _getTodayKey();
//       print("📥 [Step Event] Raw sensor steps: ${event.steps} for $todayKey");
//
//       if (!_baselineBox.containsKey(todayKey)) {
//         print("🆕 [Baseline] No baseline found for $todayKey. Setting baseline = ${event.steps}");
//         _baselineBox.put(todayKey, event.steps);
//       }else{
//
//       }
//
//
//       final baseline = _baselineBox.get(todayKey) ?? 0;
//       print("📏 [Baseline] Baseline for $todayKey: $baseline");
//
//       int todaySteps = event.steps - baseline;
//       if (todaySteps < 0) {
//         print("⚠️ [Step Calculation] Negative steps detected, resetting to 0");
//         todaySteps = 0;
//       }
//
//       steps.value = todaySteps;
//       progress.value = todaySteps / targetSteps;
//
//       print("✅ [Steps Updated] Today steps: $todaySteps | Progress: ${progress.value}");
//
//       _stepsBox.put(todayKey, todaySteps);
//       print("💾 [Hive Save] Steps for $todayKey saved successfully");
//
//     }).onError((error) {
//       print("❌ [Step Counter Error] $error");
//     });
//   }
//
//   void stopTracking() {
//     print("🛑 [stopTracking] Step tracking stopped (no stream pause available)");
//   }
//
//   void clearAllData() {
//     _stepsBox.clear();
//     _baselineBox.clear();
//     steps.value = 0;
//     progress.value = 0.0;
//     print("🗑️ [clearAllData] All steps and baseline data cleared");
//   }
//
//   void simulateNextDay() {
//     _testDate = (_testDate ?? DateTime.now()).add(const Duration(days: 1));
//     print("⏭️ [simulateNextDay] Simulated next day: ${_getTodayKey()}");
//     loadSavedSteps();
//   }
//
//   void resetSimulation() {
//     print("🔄 [resetSimulation] Resetting to real current day");
//     _testDate = null;
//     loadSavedSteps();
//   }
// }

// class StepCounterWidgetController extends GetxController {
//   RxInt steps = 0.obs;
//   RxDouble progress = 0.0.obs;
//   final int targetSteps = 12500;
//   late Stream<StepCount> _stepStream;
//
//   final Box<int> _stepsBox = Hive.box<int>('stepsBox');
//
//   @override
//   void onInit() {
//     super.onInit();
//     loadSavedSteps();
//     initStepCounter();
//   }
//
//   void loadSavedSteps() {
//     final todayKey = _getTodayKey();
//     steps.value = _stepsBox.get(todayKey, defaultValue: 0) ?? 0;
//     progress.value = steps.value / targetSteps;
//   }
//
//   void initStepCounter() {
//     _stepStream = Pedometer.stepCountStream;
//     _stepStream.listen((StepCount event) {
//       final todayKey = _getTodayKey();
//       int stepCount = event.steps; // cumulative since boot
//       print("Step counter: $stepCount");
//       steps.value = stepCount;
//       progress.value = stepCount / targetSteps;
//       _stepsBox.put(todayKey, stepCount); // store locally
//     }).onError((error) {
//       print("Step counter error: $error");
//     });
//   }
//
//   String _getTodayKey() {
//     final now = DateTime.now();
//     return "${now.year}-${now.month}-${now.day}";
//   }
// }

// import 'package:get/get.dart';
//
// class StepCounterWidgetController extends GetxController {
//   RxInt steps = 2123.obs;
//
//
//   Future<void> getSteps() async {
//   print("!!!!!!!!Steps!");
//   }
//
//   @override
//   void onInit() {
//     super.onInit();
//     getSteps();
//   }
//
// }
