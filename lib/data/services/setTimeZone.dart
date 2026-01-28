import 'package:desa/features/authentication/repositories/auth_repo.dart';
import 'package:desa/utils/components/snackbar/app_snackbar.dart';
import 'package:desa/utils/constants/enum.dart';
import 'package:flutter/material.dart';
import 'package:flutter_timezone/flutter_timezone.dart';

class SetTimeZone {
  Future<void> sendCurrentTimezone(BuildContext context) async {
    final _authRepo = AuthRepo();

    try {
      final now = DateTime.now();
      final timeZoneAbbreviation = now.timeZoneName; // e.g., "IST"

      // Dynamically get the full timezone identifier using flutter_native_timezone
      final fullTimeZone = await FlutterTimezone.getLocalTimezone();

      print("TimeZone Abbreviation: $timeZoneAbbreviation");
      print("Full TimeZone: $fullTimeZone");

      final body = {
        "timezone": fullTimeZone, // Send the full timezone like "Asia/Kolkata"
      };

      // -- Call your API endpoint here
      final response = await _authRepo.setTimeZone(body);

      print(response);

      print("^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^");
      if (context.mounted) {
        // AppSnackBar.showSnackbar(
        //   context: context,
        //   title: "Timezone Sent",
        //   message: fullTimeZone, // Display the full timezone
        // );
      }
    } catch (error, stackTrace) {
      if (context.mounted) {
        // AppSnackBar.showSnackbar(
        //   type: SnackbarType.error,
        //   context: context,
        //   title: "Timezone Error",
        //   message: error.toString(),
        // );
      }
    } finally {

    }
  }
}
