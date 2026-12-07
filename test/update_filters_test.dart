import 'package:flutter_test/flutter_test.dart';

import 'package:due_this_week/features/updates/domain/class_update.dart';
import 'package:due_this_week/features/updates/domain/update_filters.dart';

ClassUpdate _update(
  String id,
  DateTime due, {
  UpdateType type = UpdateType.quiz,
  String subject = 'Databases',
}) {
  return ClassUpdate(
    id: id,
    title: 'Title $id',
    subject: subject,
    type: type,
    dueDate: due,
    addedByUid: 'uid',
    addedByName: 'Name',
    createdAt: DateTime(2026, 1, 1),
  );
}

void main() {
  final weekStart = DateTime(2026, 11, 30); // Monday

  group('UpdateFilters.forWeek', () {
    test('keeps only updates inside the week, soonest first', () {
      final all = [
        _update('late', DateTime(2026, 12, 6, 23, 59)),
        _update('early', DateTime(2026, 11, 30, 8)),
        _update('before', DateTime(2026, 11, 29, 23, 59)),
        _update('after', DateTime(2026, 12, 7)),
      ];

      final result = UpdateFilters.forWeek(all, weekStart: weekStart);

      expect(result.map((u) => u.id), ['early', 'late']);
    });

    test('filters by type and by subject', () {
      final all = [
        _update('a', DateTime(2026, 12, 1), type: UpdateType.quiz, subject: 'OS'),
        _update('b', DateTime(2026, 12, 2), type: UpdateType.notice, subject: 'OS'),
        _update('c', DateTime(2026, 12, 3), type: UpdateType.quiz, subject: 'DB'),
      ];

      final quizzes = UpdateFilters.forWeek(
        all,
        weekStart: weekStart,
        type: UpdateType.quiz,
      );
      final osOnly = UpdateFilters.forWeek(
        all,
        weekStart: weekStart,
        subject: 'OS',
      );

      expect(quizzes.map((u) => u.id), ['a', 'c']);
      expect(osOnly.map((u) => u.id), ['a', 'b']);
    });
  });

  group('UpdateFilters.groupByDay', () {
    test('groups updates that share a day', () {
      final updates = [
        _update('a', DateTime(2026, 12, 1, 9)),
        _update('b', DateTime(2026, 12, 1, 15)),
        _update('c', DateTime(2026, 12, 3, 10)),
      ];

      final groups = UpdateFilters.groupByDay(updates);

      expect(groups.keys.toList(), [DateTime(2026, 12, 1), DateTime(2026, 12, 3)]);
      expect(groups[DateTime(2026, 12, 1)]!.length, 2);
    });
  });
}
