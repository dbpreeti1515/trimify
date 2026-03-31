import 'dart:async';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../services/health_service.dart';
import 'package:hive/hive.dart';
import '../../../../../data/datasources/remote/network_api_service.dart'
    show ResponseType, MapSS;
import '../../../../../utils/components/snackbar/app_snackbar.dart'
    show AppSnackBar;
import '../../../model/steps_model.dart';
import '../../../repository/step_counter_repository.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:flutter_activity_recognition/flutter_activity_recognition.dart';

class StepCounterWidgetController extends GetxController
    with WidgetsBindingObserver {
  RxInt steps = 0.obs;
  RxDouble progress = 0.0.obs;
  RxInt targetSteps = 6000.obs;
  RxBool isRefreshing = false.obs;

  Timer? _timer;
  final HealthService _healthService = HealthService();
  StreamSubscription? _activitySubscription;

  // 🚶 Activity status ("walking", "running", "stopped")
  RxString activityStatus = "Stopped".obs;

  final Box<int> _stepsBox = Hive.box<int>('dailySteps');
  final Box<int> _baselineBox = Hive.box<int>('baselineSteps');
  final Box<int> _targetBox = Hive.box<int>('targetSteps');

  // 🕒 Last known step count to calculate delta for activity detection
  // (Removing since activity is now handled by activity_recognition_flutter)
  // int _lastSyncSteps = 0;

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

    // Perform a silent check on startup instead of auto-requesting
    _initialPermissionCheck();
    requestPermission(isManual: false);
  }

  Future<void> _initialPermissionCheck() async {
    print("📍 [Step Counter] Initial silent permission check...");
    bool granted = await _healthService.checkPermissionsStatus();
    if (granted) {
      print("✅ [Step Counter] Permissions already granted. Initializing...");
      isPermissionDenied.value = false;
      initStepCounter();
    } else {
      print("⚠️ [Step Counter] Permissions not yet granted. Waiting for user.");
      // We don't force a popup immediately on screen load if we can avoid it,
      // or we can call requestPermission(isManual: false) if that's the desired UX.
      // Given the user report, let's just mark it as denied/not-granted to show UI.
      isPermissionDenied.value = true;
    }
  }

  @override
  void onClose() {
    WidgetsBinding.instance.removeObserver(this);
    _timer?.cancel();
    _activitySubscription?.cancel();
    super.onClose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) async {
    if (state == AppLifecycleState.resumed) {
      print("🔄 [Step Counter] App resumed. Re-checking permission status...");

      // Silent check - updates UI if user granted permissions in Settings
      bool currentlyGranted = await _healthService.checkPermissionsStatus();

      if (currentlyGranted) {
        print("✅ [Step Counter] Permissions found on resume! Syncing...");
        if (isPermissionDenied.value) {
          isPermissionDenied.value = false;
          initStepCounter(); // Start polling if it wasn't running
        }
        _syncSteps();
      } else {
        print("⚠️ [Step Counter] Permissions still missing on resume.");
        // We stay in whatever state we were. If the user revoked it,
        // they'll see the permission screen when they try to interact or on next load.
        // Avoid aggressively flipping isPermissionDenied.value = true here
        // to prevent UI flickering if the check is momentarily flaky.
      }
    }
  }

  RxBool isPermissionDenied = false.obs;
  bool _isRequestingPermission = false;
  // bool _isFirstCheck = true; // Flag to allow the first auto-request

  // =============================
  // 🎯 Target Steps
  // =============================

  Future<void> requestPermission({bool isManual = false}) async {
    if (_isRequestingPermission) {
      print("⚠️ [Step Counter] Already requesting permissions. Ignoring call.");
      return;
    }
    _isRequestingPermission = true;

    try {
      print(
          "📍 [Step Counter] Checking Health permissions... Manual: $isManual");

      // 1. Android Specific: Request Physical Activity Permission first
      if (Platform.isAndroid) {
        print(
            "🤖 [Step Counter] Requesting Activity Recognition permission...");
        PermissionStatus status =
            await Permission.activityRecognition.request();
        print("🤖 [Step Counter] Activity Recognition status: $status");

        if (status.isDenied || status.isPermanentlyDenied) {
          print("❌ [Step Counter] Activity Recognition Denied.");
          isPermissionDenied.value = true;
          if (isManual && status.isPermanentlyDenied) {
            openAppSettings();
          }
          return;
        }

        // Check Health Connect availability
        bool hcAvailable =
            await _healthService.checkHealthConnectAvailability();
        if (!hcAvailable) {
          print("⚠️ [Step Counter] Health Connect not available/installed.");
          // We can show a snackbar or helpful message here if manual
          if (isManual) {
            AppSnackBar.showToast(
                message:
                    "Please install and set up Health Connect for Google Fit integration.");
          }
        }
      }

      // 2. Unified request using HealthService (Platform Auth)
      bool authorized = await _healthService.requestPermissions();
      print("📍 [Step Counter] requestPermissions result: $authorized");

      if (authorized) {
        print("✅ [Step Counter] Health Permissions Granted (UI Updated)");
        isPermissionDenied.value = false;
        initStepCounter();
      } else {
        print("❌ [Step Counter] Health Permissions Denied (UI Updated)");
        isPermissionDenied.value = true;
        if (isManual) {
          print("⚠️ [Step Counter] Manual request denied. Opening settings...");
          openAppSettings();
        }
      }
    } catch (e) {
      print("❌ [Step Counter] Error in requestPermission: $e");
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
    print("📡 [Step Counter] Initializing Polling System...");

    // Immediate sync
    _syncSteps();

    // Periodic sync every 10 seconds while app is open
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 10), (timer) {
      _syncSteps();
    });

    // Activity Recognition Subscription
    _activitySubscription?.cancel();
    _activitySubscription = _healthService.activityStream.listen((activity) {
      print(
          "🏃 [Activity] Type: ${activity.type}, Confidence: ${activity.confidence}");

      switch (activity.type) {
        case ActivityType.WALKING:
          activityStatus.value = "walking";
          break;
        case ActivityType.RUNNING:
          activityStatus.value = "running";
          break;
        default:
          activityStatus.value = "stopped";
          break;
      }

      print("🏃 [Activity] Mapped to: ${activityStatus.value}");
    });
  }

  /// High Water Mark Sync Logic
  /// local = HealthKit/Connect
  /// server = Backend
  /// display = MAX(local, server)
  /// High Water Mark Sync Logic
  /// local = HealthKit/Connect
  /// server = Backend
  /// display = MAX(local, server)
  Future<void> refreshSteps() async {
    if (isRefreshing.value) return;

    // 1. Check if permissions are already granted

    bool granted = await _healthService.checkPermissionsStatus();

    if (!granted) {
      print(
          "⚠️ [Step Counter] Permissions missing, requesting before refresh...");
      // requestPermission(isManual: true) will prompt the user and
      // automatically start the sync if they grant access.
      await requestPermission(isManual: true);
      return;
    }

    // 2. If already granted, perform the manual refresh
    isRefreshing.value = true;
    try {
      print("🔄 [Step Counter] Manual refresh started...");
      await _syncSteps();
      AppSnackBar.showToast(message: "Steps updated");
    } catch (e) {
      print("❌ [Step Counter] Manual refresh failed: $e");
    } finally {
      isRefreshing.value = false;
    }
  }

  Future<void> _syncSteps() async {
    print("\n🔄 [Sync] ========= START SYNC =========");
    try {
      final todayKey = _getTodayKey();

      // 1. Fetch Local Steps (HealthKit / Health Connect)
      print("🔍 [Sync] calling HealthService.getTodaySteps()...");
      int localSteps = await _healthService.getTodaySteps();
      print("🔍 [Sync] Local Steps (Platform): $localSteps");

      // 2. Fetch Server Steps (Optimistic - use last known if fetch fails/slow?)
      // Actually, we should fetch fresh to be accurate, but let's use the box value first
      // to update UI instantly, then fetch backend in background?
      // For now, let's look at `loadSavedSteps` logic.
      int serverSteps = _stepsBox.get(todayKey) ?? 0;
      print("🔍 [Sync] Server/Cached Steps (Hive): $serverSteps");

      // Decide "Display Steps" (High Water Mark)
      int displaySteps = (localSteps > serverSteps) ? localSteps : serverSteps;
      print(
          "🧮 [Sync] Max Wins Logic: MAX($localSteps, $serverSteps) = $displaySteps");

      steps.value = displaySteps;
      progress.value =
          (targetSteps.value > 0) ? displaySteps / targetSteps.value : 0.0;

      // 3. Logic: If Local > Server, Push to Backend
      if (localSteps > serverSteps) {
        print(
            "🚀 [Sync] ACTION: Local > Server. Pushing $localSteps to Backend...");
        await sendStepsToBackend(localSteps);
        // Update local cache of server steps
        _stepsBox.put(todayKey, localSteps);
        print("💾 [Sync] Updated Hive Cache to $localSteps");
      } else if (serverSteps > localSteps) {
        print("ℹ️ [Sync] ACTION: Server > Local. Keeping Server value on UI.");
        // If Server > Local, it means we have data from another device.
        // We just display it (done above).
        // Optionally, fetch fresh from backend to be sure cache isn't stale.
        // Maybe do this less frequently.
        if (DateTime.now().second % 30 == 0) {
          // simplified throttling
          print(
              "🌐 [Sync] Throttled check: Fetching fresh data from backend...");
          fetchStepsFromBackendForToday(todayKey);
        }
      } else {
        print("✅ [Sync] ACTION: In Sync ($localSteps). No action needed.");
      }

      // Update baseline for next check
      // _lastSyncSteps = displaySteps;
    } catch (e) {
      print("❌ [Sync Error] $e");
    }
    print("🔄 [Sync] ========= END SYNC =========\n");
  }

  /// 🧪 Simulation Helper: Manually set activity status for testing UI
  void simulateActivity(String type) {
    print("🧪 [Simulation] Setting activity status to: $type");
    activityStatus.value = type.toLowerCase();
    // Stop the polling timer temporarily so it doesn't overwrite the simulation immediately
    _timer?.cancel();
    // Restart after 30 seconds
    Future.delayed(const Duration(seconds: 30), () {
      if (!isClosed) initStepCounter();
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
