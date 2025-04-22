import 'package:intl/intl.dart';

String formatDate(String dateStr) {
  try {
    DateTime date = DateTime.parse(dateStr);
    return DateFormat('MMMM dd, yyyy').format(date);
  } catch (e) {
    // Return an error message or empty string in case of invalid format
    return 'Invalid date';
  }
}

String formatTime(String dateTimeString) {
  if (dateTimeString.trim().isEmpty) return "";

  try {
    // Parse as UTC
    DateTime utcDateTime = DateTime.parse(dateTimeString);

    // Convert to local timezone
    DateTime localDateTime = utcDateTime.toLocal();

    // Format in hh:mm AM/PM
    return DateFormat('hh:mm a').format(localDateTime);
  } catch (e) {
    return "";
  }
}