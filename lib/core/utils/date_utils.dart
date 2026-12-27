// lib/core/utils/date_utils.dart

/// Date formatting / parsing helpers. No `intl` dependency — everything
/// is simple and English-only for V1.
class AppDateUtils {
  static const List<String> _shortDays = [
    'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun',
  ];
  static const List<String> _shortMonths = [
    'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
    'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
  ];
  static const List<String> _longMonths = [
    'January', 'February', 'March', 'April', 'May', 'June',
    'July', 'August', 'September', 'October', 'November', 'December',
  ];

  /// `yyyy-mm-dd`
  static String ymd(DateTime d) {
    final m = d.month.toString().padLeft(2, '0');
    final day = d.day.toString().padLeft(2, '0');
    return '${d.year}-$m-$day';
  }

  static DateTime fromYmd(String s) {
    final p = s.split('-');
    return DateTime(int.parse(p[0]), int.parse(p[1]), int.parse(p[2]));
  }

  /// `Mon, 27 Dec 2026`
  static String humanDate(DateTime d) =>
      '${_shortDays[d.weekday - 1]}, ${d.day} ${_shortMonths[d.month - 1]} ${d.year}';

  /// `December 2026`
  static String monthYear(DateTime d) =>
      '${_longMonths[d.month - 1]} ${d.year}';

  /// `27 Dec 2026` (compact, for list rows)
  static String shortDate(DateTime d) =>
      '${d.day} ${_shortMonths[d.month - 1]} ${d.year}';

  static bool isSameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;
}
