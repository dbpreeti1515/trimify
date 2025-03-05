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
  // Check if the string is empty or only whitespace.
  if (dateTimeString.trim().isEmpty) {
    return "";
  }
  try {
    DateTime dateTime = DateTime.parse(dateTimeString);
    return DateFormat('hh:mm a').format(dateTime);
  } catch (e) {
    // Optionally log the error
    // print("Error parsing date time: $e");
    return "";
  }
}