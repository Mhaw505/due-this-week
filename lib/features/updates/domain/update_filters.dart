import '../../../core/utils/date_helpers.dart';
import 'class_update.dart';

/// Pure functions for picking and grouping updates.
class UpdateFilters {
  UpdateFilters._();

  /// Updates due inside the week that starts on [weekStart], soonest first.
  static List<ClassUpdate> forWeek(
    List<ClassUpdate> all, {
    required DateTime weekStart,
    UpdateType? type,
    String? subject,
  }) {
    final weekEnd = DateHelpers.addDays(weekStart, 7);
    final result = all
        .where(
          (u) =>
              !u.dueDate.isBefore(weekStart) &&
              u.dueDate.isBefore(weekEnd) &&
              (type == null || u.type == type) &&
              (subject == null || u.subject == subject),
        )
        .toList()
      ..sort((a, b) => a.dueDate.compareTo(b.dueDate));
    return result;
  }

  /// Groups already-sorted updates by day. Keys are midnight dates.
  static Map<DateTime, List<ClassUpdate>> groupByDay(List<ClassUpdate> updates) {
    final groups = <DateTime, List<ClassUpdate>>{};
    for (final update in updates) {
      groups
          .putIfAbsent(DateHelpers.dateOnly(update.dueDate), () => [])
          .add(update);
    }
    return groups;
  }
}
