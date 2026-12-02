/// Helper utility for handling Bangladesh Standard Time (BST / UTC+6)
class TimeUtils {
  /// Returns current DateTime converted to Bangladesh Standard Time (UTC+6)
  static DateTime get nowBst {
    return DateTime.now().toUtc().add(const Duration(hours: 6));
  }

  /// Returns today's date string in 'YYYY-MM-DD' format based on BST (UTC+6)
  static String get todayBstDateString {
    return getBstDateString(nowBst);
  }

  /// Formats any given [dateTime] into 'YYYY-MM-DD' string
  static String getBstDateString(DateTime dateTime) {
    final year = dateTime.year.toString().padLeft(4, '0');
    final month = dateTime.month.toString().padLeft(2, '0');
    final day = dateTime.day.toString().padLeft(2, '0');
    return '$year-$month-$day';
  }

  /// Calculates calendar days difference between two dates
  static int daysDifferenceBst(DateTime date1, DateTime date2) {
    final d1 = DateTime.utc(date1.year, date1.month, date1.day);
    final d2 = DateTime.utc(date2.year, date2.month, date2.day);
    return d1.difference(d2).inDays;
  }
}
