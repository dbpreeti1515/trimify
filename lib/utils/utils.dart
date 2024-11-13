class Utils {
  // Create a function named parseDuration which returns Duration by parsing the duration
  static Duration parseDuration(String duration) {
    List<String> parts = duration.split(':');
    int hours = int.parse(parts[0]);
    int minutes = int.parse(parts[1]);
    // Split seconds into integer and fractional parts
    List<String> secondsParts = parts[2].split('.');
    int seconds = int.parse(secondsParts[0]);
    int milliseconds = secondsParts.length > 1
        ? int.parse(secondsParts[1].padRight(3, '0').substring(0, 3))
        : 0;

    return Duration(
        hours: hours,
        minutes: minutes,
        seconds: seconds,
        milliseconds: milliseconds);
  }

  // Function Returns String 2h 30m by parsing the duration
  static String parseDurationToHourMinute(String time) {
    final duration = parseDuration(time);
    String twoDigits(int n) => n.toString().padLeft(2, "0");
    String twoDigitHours = twoDigits(duration.inHours.remainder(24));
    String twoDigitMinutes = twoDigits(duration.inMinutes.remainder(60));
    final String result;
    if (twoDigitHours == "00") {
      result = "${twoDigitMinutes}m";
    } else {
      result = "${twoDigitHours}h ${twoDigitMinutes}m";
    }
    return result;
  }
}
