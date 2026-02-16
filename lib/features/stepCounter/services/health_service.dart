import 'package:health/health.dart';
import 'dart:io';
import 'package:flutter_activity_recognition/flutter_activity_recognition.dart';

class HealthService {
  static final HealthService _instance = HealthService._internal();
  factory HealthService() => _instance;
  HealthService._internal();

  final Health _health = Health();
  final FlutterActivityRecognition _activityRecognition =
      FlutterActivityRecognition.instance;

  /// Types of data we want to fetch
  /// Types of data we want to fetch
  /// Listing STEPS twice to explicitly request READ and WRITE separately
  static const List<HealthDataType> _dataTypes = [
    HealthDataType.STEPS,
  ];

  /// Permissions: Use READ_WRITE for simplicity and to cover both needs
  static final List<HealthDataAccess> _permissions = [
    HealthDataAccess.READ_WRITE,
  ];

  /// Configure Health Connect (Android Only)
  /// Returns check status
  Future<bool> checkHealthConnectAvailability() async {
    if (Platform.isAndroid) {
      try {
        // Check if Health Connect is available on the device
        HealthConnectSdkStatus? status =
            await _health.getHealthConnectSdkStatus();
        print("🤖 [HealthService] Health Connect SDK Status: $status");

        if (status == HealthConnectSdkStatus.sdkAvailable) {
          return true;
        } else if (status == HealthConnectSdkStatus.sdkUnavailable) {
          print(
              "❌ [HealthService] Health Connect is unavailable on this device.");
        } else if (status ==
            HealthConnectSdkStatus.sdkUnavailableProviderUpdateRequired) {
          print("⚠️ [HealthService] Health Connect needs an update.");
        }
        return false;
      } catch (e) {
        print("Health Connect check failed: $e");
        return false;
      }
    }
    return true; // iOS doesn't use Health Connect app
  }

  /// Request Authorization
  Future<bool> requestPermissions() async {
    print("🔍 [HealthService] Requesting permissions for $_dataTypes...");
    try {
      if (Platform.isAndroid) {
        print(
            "🤖 [HealthService] Detected Android. Proactively checking Health Connect...");
        bool hcAvailable = await checkHealthConnectAvailability();
        if (!hcAvailable) {
          print(
              "⚠️ [HealthService] Health Connect not available. Steps might stay 0.");
          // We still try to request, but it might fail or show native prompts
        }
      } else if (Platform.isIOS) {
        print("🍎 [HealthService] Detected iOS.");
      }

      bool authorized = await _health.requestAuthorization(
        _dataTypes,
        permissions: _permissions,
      );

      print("🔍 [HealthService] requestAuthorization returned: $authorized");

      if (authorized) {
        print("✅ [HealthService] Health Permissions Granted");

        // Also check/request Activity Recognition permissions
        final activityStatus = await _activityRecognition.checkPermission();
        if (activityStatus == ActivityPermission.PERMANENTLY_DENIED ||
            activityStatus == ActivityPermission.DENIED) {
          await _activityRecognition.requestPermission();
        } else {
          print("✅ [HealthService] Activity Recognition Permissions Granted");
        }
      } else {
        print("❌ [HealthService] Permissions Denied by user/OS.");
      }
      return authorized;
    } catch (e) {
      print("❌ [HealthService] Exception during requestPermissions: $e");
      return false;
    }
  }

  /// Check Permissions Status (Silent)
  /// Returns true if ALREADY granted. Does not request.
  Future<bool> checkPermissionsStatus() async {
    try {
      // On some Android devices, hasPermissions returns false if Health Connect is not configured
      // even if permissions were technically granted before.
      bool? hasPerms = await _health.hasPermissions(
        _dataTypes,
        permissions: _permissions,
      );
      print("🔍 [HealthService] checkPermissionsStatus (silent): $hasPerms");
      return hasPerms == true;
    } catch (e) {
      print("❌ [HealthService] Error checking permissions status: $e");
      return false;
    }
  }

  /// Check Permissions Status (Granular Debug)
  /// Returns true if ALREADY granted. Does not request.
  Future<bool> checkPermissionsStatusDebug() async {
    try {
      print("🔍 [HealthService] Checking permissions granularly...");
      for (var type in _dataTypes) {
        bool? status = await _health.hasPermissions([type],
            permissions: [HealthDataAccess.READ]); // Simply check read for now
        print("   - Permission for $type (READ): $status");
      }

      bool? hasPerms = await _health.hasPermissions(
        _dataTypes,
        permissions: _permissions,
      );
      print("🔍 [HealthService] Aggregate checkPermissionsStatus: $hasPerms");
      return hasPerms == true;
    } catch (e) {
      print("❌ [HealthService] Error checking permissions status: $e");
      return false;
    }
  }

  /// Get Total Steps for Today (Aggregated)
  Future<int> getTodaySteps() async {
    print("🔍 [HealthService] Fetching today's steps from platform...");
    try {
      // 1. Check Permissions
      bool? hasPerms = await _health.hasPermissions(
        _dataTypes,
        permissions: _permissions,
      );
      print("🔍 [HealthService] hasPermissions result: $hasPerms");

      if (hasPerms == false) {
        print("⚠️ [HealthService] Permissions check failed. Steps will be 0.");
        return 0;
      }

      // 2. Platform Specific Availability (Android)
      if (Platform.isAndroid) {
        bool hcAvailable = await checkHealthConnectAvailability();
        if (!hcAvailable) {
          print("⚠️ [HealthService] Health Connect unavailable. Returning 0.");
          return 0;
        }
      }

      final now = DateTime.now();
      final midnight = DateTime(now.year, now.month, now.day);

      print("🔍 [HealthService] Query Interval: $midnight to $now");

      // Use the plugin's built-in step aggregator
      int? steps = await _health.getTotalStepsInInterval(midnight, now);
      print(
          "🦶 [HealthService] Platform Aggregated Steps: ${steps ?? 'null (0)'}");

      // 3. Fallback/Verification: Fetch raw data if aggregated is 0/null
      // This helps debug if the issue is with aggregation or visibility
      if (steps == 0 || steps == null) {
        print(
            "🔍 [HealthService] Found 0 steps. Verifying with raw data fetch...");
        List<HealthDataPoint> data = await _health.getHealthDataFromTypes(
            startTime: midnight, endTime: now, types: _dataTypes);

        print("🔍 [HealthService] Raw data point count: ${data.length}");
        if (data.isNotEmpty) {
          // If we have raw points but 0 aggregated, it might be a deduplication or source issue
          // Sum them up manually for comparison in logs
          double sum = 0;
          for (var p in data) {
            if (p.value is NumericHealthValue) {
              sum += (p.value as NumericHealthValue).numericValue;
            }
          }
          print("🔍 [HealthService] Manual sum of raw points: $sum");
          // We stick to the platform's 'getTotalStepsInInterval' for accuracy (deduplication)
          // but we print the sum to help the developer see if data exists at all.
        } else {
          if (Platform.isAndroid) {
            print(
                "💡 [Android Tip] Ensure Google Fit is syncing to Health Connect.");
          }
        }
      }

      return steps ?? 0;
    } catch (e) {
      print("❌ [HealthService] Error fetching steps: $e");
      return 0;
    }
  }

  /// (Optional) Write steps to Health Store (if Server has more)
  /// Note: Writing steps often creates duplicates if not careful with source.
  /// Use with caution.
  Future<bool> writeSteps(
      int steps, DateTime startTime, DateTime endTime) async {
    print("🔍 [HealthService] Attempting to write $steps steps to platform...");
    try {
      bool success = await _health.writeHealthData(
        value: steps.toDouble(),
        type: HealthDataType.STEPS,
        startTime: startTime,
        endTime: endTime,
      );
      print(success
          ? "✅ [HealthService] Write Successful"
          : "❌ [HealthService] Write Failed");
      return success;
    } catch (e) {
      print("❌ [HealthService] Error writing steps: $e");
      return false;
    }
  }

  /// Stream of user activity updates
  Stream<Activity> get activityStream => _activityRecognition.activityStream;

  /// Fetch total steps for a specific interval (aggregated by platform)
  Future<int> getIntervalSteps(DateTime startTime, DateTime endTime) async {
    try {
      bool? hasPerms = await _health.hasPermissions(
        _dataTypes,
        permissions: _permissions,
      );
      if (hasPerms == false) return 0;

      int? steps = await _health.getTotalStepsInInterval(startTime, endTime);
      return steps ?? 0;
    } catch (e) {
      print("❌ [HealthService] Error fetching interval steps: $e");
      return 0;
    }
  }

  /// Fetch raw steps data points for a given interval
  Future<List<HealthDataPoint>> getStepsIntervalData(
      DateTime startTime, DateTime endTime) async {
    print("🔍 [HealthService] Fetching steps from $startTime to $endTime...");
    try {
      bool? hasPerms = await _health.hasPermissions(
        _dataTypes,
        permissions: _permissions,
      );

      if (hasPerms == false) {
        print("⚠️ [HealthService] Permissions check failed.");
        return [];
      }

      List<HealthDataPoint> data = await _health.getHealthDataFromTypes(
          startTime: startTime, endTime: endTime, types: _dataTypes);

      return data;
    } catch (e) {
      print("❌ [HealthService] Error fetching interval steps: $e");
      return [];
    }
  }
}
