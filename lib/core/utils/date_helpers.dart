import 'package:intl/intl.dart';

import '../constants/app_strings.dart';

/// Date maths and formatting. Dates are always real DateTime values;
/// day names and labels are worked out here, never stored.
class DateHelpers {
  DateHelpers._();

  static DateTime dateOnly(DateTime d) => DateTime(d.year, d.month, d.day);

  static DateTime addDays(DateTime d, int days) =>
      DateTime(d.year, d.month, d.day + days);

  static bool isSameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;

  /// Monday (00:00) of the week that contains [date].
  static DateTime startOfWeek(DateTime date) =>
      DateTime(date.year, date.month, date.day - (date.weekday - 1));

  static int daysBetween(DateTime from, DateTime to) =>
      DateTime.utc(to.year, to.month, to.day)
          .difference(DateTime.utc(from.year, from.month, from.day))
          .inDays;

  /// "30 Nov – 6 Dec"
  static String weekRange(DateTime weekStart) {
    final format = DateFormat('d MMM');
    return '${format.format(weekStart)} – ${format.format(addDays(weekStart, 6))}';
  }

  /// "Today · Sat, 5 Dec" or "Wed, 9 Dec"
  static String dayHeader(DateTime day, DateTime today) {
    final label = DateFormat('EEE, d MMM').format(day);
    return isSameDay(day, today) ? '${AppStrings.today} · $label' : label;
  }

  static String weekdayShort(DateTime day) => DateFormat('E').format(day);

  static String dayNumber(DateTime day) => DateFormat('d').format(day);

  /// "10:00 am"
  static String time(DateTime d) => DateFormat('h:mm a').format(d).toLowerCase();

  /// "Wed, 9 Dec · 10:00 am"
  static String fullDate(DateTime d) =>
      '${DateFormat('EEE, d MMM').format(d)} · ${time(d)}';

  /// "Wed, 9 Dec 2026"
  static String pickerDate(DateTime d) => DateFormat('EEE, d MMM y').format(d);

  /// "5 Dec"
  static String shortDate(DateTime d) => DateFormat('d MMM').format(d);

  /// "today", "tomorrow", "in 4 days", "yesterday", "3 days ago"
  static String relativeDay(DateTime due, DateTime now) {
    final days = daysBetween(now, due);
    if (days == 0) return 'today';
    if (days == 1) return 'tomorrow';
    if (days == -1) return 'yesterday';
    return days > 0 ? 'in $days days' : '${-days} days ago';
  }
}
