abstract final class TimeFormatter {
  /// Formats a "HH:mm:ss" string into a clean 12-hour display like "9:45 AM".
  static String formatPublishedTime(String rawTime) {
    final parts = rawTime.split(':');
    if (parts.length < 2) return rawTime;

    final hour = int.tryParse(parts[0]);
    final minute = int.tryParse(parts[1]);
    if (hour == null || minute == null) return rawTime;

    final period = hour >= 12 ? 'PM' : 'AM';
    final displayHour = hour % 12 == 0 ? 12 : hour % 12;
    final displayMinute = minute.toString().padLeft(2, '0');
    return '$displayHour:$displayMinute $period';
  }
}
