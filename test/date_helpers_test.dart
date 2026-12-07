import 'package:flutter_test/flutter_test.dart';

import 'package:due_this_week/core/utils/date_helpers.dart';

void main() {
  group('DateHelpers', () {
    test('startOfWeek returns the Monday of that week', () {
      final monday = DateTime(2026, 11, 30);
      expect(DateHelpers.startOfWeek(DateTime(2026, 12, 5)), monday); // Saturday
      expect(DateHelpers.startOfWeek(DateTime(2026, 12, 6)), monday); // Sunday
      expect(DateHelpers.startOfWeek(monday), monday);
    });

    test('weekRange shows the first and last day', () {
      expect(DateHelpers.weekRange(DateTime(2026, 11, 30)), '30 Nov – 6 Dec');
    });

    test('time is formatted in lowercase', () {
      expect(DateHelpers.time(DateTime(2026, 12, 9, 10, 0)), '10:00 am');
      expect(DateHelpers.time(DateTime(2026, 12, 9, 23, 59)), '11:59 pm');
    });

    test('relativeDay describes the distance in days', () {
      final now = DateTime(2026, 12, 5, 15);
      expect(DateHelpers.relativeDay(DateTime(2026, 12, 5, 9), now), 'today');
      expect(DateHelpers.relativeDay(DateTime(2026, 12, 6), now), 'tomorrow');
      expect(DateHelpers.relativeDay(DateTime(2026, 12, 9), now), 'in 4 days');
      expect(DateHelpers.relativeDay(DateTime(2026, 12, 4), now), 'yesterday');
      expect(DateHelpers.relativeDay(DateTime(2026, 12, 2), now), '3 days ago');
    });
  });
}
