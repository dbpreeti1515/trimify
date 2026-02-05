import 'package:health/health.dart';
import 'dart:io';

class HealthService {
  static final HealthService _instance = HealthService._internal();
  factory HealthService() => _instance;
  HealthService._internal();

  final Health _health = Health();

  /// Types of data we want to fetch
  /// Types of data we want to fetch
  /// Listing STEPS twice to explicitly request READ and WRITE separately
  static const List<HealthDataType> _dataTypes = [
    HealthDataType.STEPS,
    HealthDataType.STEPS,
  ];

  /// Permissions: Explicitly separate Read and Write to force iOS UI to show both sections
  static final List<HealthDataAccess> _permissions = [
    HealthDataAccess.READ,
    HealthDataAccess.WRITE,
  ];

  /// Configure Health Connect (Android Only)
  /// Returns check status
  Future<bool> checkHealthConnectAvailability() async {
    if (Platform.isAndroid) {
      try {
        // For Health package v10+ it handles this internaly mostly,
        // but we can check if Health Connect is installed.
        // The plugin prompt will guide them if not installed.
        return true;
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
            "🤖 [HealthService] Detected Android. Checking Health Connect...");
      } else if (Platform.isIOS) {
        print("🍎 [HealthService] Detected iOS.");
      }

      bool authorized = await _health.requestAuthorization(
        _dataTypes,
        permissions: _permissions,
      );

      print("🔍 [HealthService] requestAuthorization returned: $authorized");

      if (!authorized) {
        print("❌ [HealthService] Permissions Denied by user/OS.");
      } else {
        print("✅ [HealthService] Permissions Granted");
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
      print("🔍 [HealthService] hasPermissions check...");
      bool? hasPerms = await _health.hasPermissions(
        _dataTypes,
        permissions: _permissions,
      );
      print("🔍 [HealthService] hasPermissions result: $hasPerms");

      // On Android, hasPermissions might return false if one differs.
      // iOS returns null if not determined.

      if (hasPerms == false) {
        // Double check logic for debugging
        print(
            "⚠️ [HealthService] Permissions check failed. Checking list logic...");
        // For now, return 0, but relying on controller to re-request if needed.
        return 0;
      }

      final now = DateTime.now();
      final midnight = DateTime(now.year, now.month, now.day);

      print("🔍 [HealthService] Query Interval: $midnight to $now");

      int? steps = await _health.getTotalStepsInInterval(midnight, now);
      print("🦶 [HealthService] Raw Steps Fetched: ${steps ?? 'null (0)'}");

      // DEBUG: If steps are 0, try fetching raw data points to see if ANYTHING is visible
      if (steps == 0 || steps == null) {
        print(
            "🔍 [HealthService] Steps are 0. Debugging with getHealthDataFromTypes...");
        List<HealthDataPoint> data = await _health.getHealthDataFromTypes(
            startTime: midnight, endTime: now, types: _dataTypes);
        print("🔍 [HealthService] Found ${data.length} raw data points.");
        if (data.isNotEmpty) {
          print("First point: ${data.first}");
        } else {
          print(
              "⚠️ [HealthService] NO raw data points found either. Check 'Sharing' in Health App.");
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
}
