import 'dart:async';

import '../../../core/utils/date_helpers.dart';
import '../domain/class_update.dart';
import '../domain/updates_repository.dart';

/// Which situation the fake repository pretends to be in. Used to test screen states.
enum FakeScenario { normal, empty, error }

/// In-memory data for Phases 2.2 and 2.3 and for guest mode. Changes live only
/// while the app runs. Dates are built from today, so the demo always has
/// updates in the current week.
class FakeUpdatesRepository implements UpdatesRepository {
  FakeUpdatesRepository({this.scenario = FakeScenario.normal, DateTime? now})
      : _updates = scenario == FakeScenario.normal
            ? _buildSamples(now ?? DateTime.now())
            : <ClassUpdate>[];

  final FakeScenario scenario;
  final List<ClassUpdate> _updates;
  final StreamController<void> _changes = StreamController<void>.broadcast();

  static const _subjects = [
    'Database Systems',
    'Information Security',
    'Mobile App Development',
    'Operating Systems',
    'Linear Algebra',
    'Other',
  ];

  void dispose() => _changes.close();

  List<ClassUpdate> _snapshot() => List<ClassUpdate>.of(_updates);

  @override
  Stream<List<ClassUpdate>> watchUpdates() async* {
    await Future<void>.delayed(const Duration(milliseconds: 700));
    if (scenario == FakeScenario.error) {
      throw Exception('Fake error for testing');
    }
    yield _snapshot();
    await for (final _ in _changes.stream) {
      yield _snapshot();
    }
  }

  @override
  Future<List<String>> getSubjects() async => List<String>.of(_subjects);

  @override
  Future<void> saveUpdate(ClassUpdate update) async {
    await Future<void>.delayed(const Duration(milliseconds: 300));
    final index = _updates.indexWhere((u) => u.id == update.id);
    if (index == -1) {
      _updates.add(update);
    } else {
      _updates[index] = update;
    }
    _changes.add(null);
  }

  @override
  Future<void> deleteUpdate(String id) async {
    await Future<void>.delayed(const Duration(milliseconds: 300));
    _updates.removeWhere((u) => u.id == id);
    _changes.add(null);
  }

  static List<ClassUpdate> _buildSamples(DateTime now) {
    final monday = DateHelpers.startOfWeek(now);
    DateTime at(int dayOffset, int hour, int minute) =>
        DateTime(monday.year, monday.month, monday.day + dayOffset, hour, minute);
    final created = now.subtract(const Duration(days: 1));

    ClassUpdate make(
      String id,
      String title,
      String subject,
      UpdateType type,
      DateTime due, {
      String? details,
      String? source,
      bool bySara = true,
    }) {
      return ClassUpdate(
        id: id,
        title: title,
        subject: subject,
        type: type,
        dueDate: due,
        details: details,
        source: source,
        addedByUid: bySara ? 'demo-sara' : 'demo-ali',
        addedByName: bySara ? 'Sara Ahmed' : 'Ali Raza',
        createdAt: created,
      );
    }

    return [
      make('u1', 'Quiz 02: Crypto', 'Information Security', UpdateType.quiz,
          at(0, 10, 0),
          details: 'Symmetric encryption, AES modes and RSA key exchange.',
          source: 'Class WhatsApp group'),
      make('u2', 'Group project demo', 'Mobile App Development',
          UpdateType.presentation, at(2, 14, 0),
          details: 'Five minutes per group. Bring the app on a phone.',
          bySara: false),
      make('u3', 'OS Lab Report 04', 'Operating Systems', UpdateType.assignment,
          at(4, 17, 0),
          source: 'Google Classroom'),
      make('u4', 'Guest lecture room change', 'Information Security',
          UpdateType.notice, at(5, 9, 30),
          details: 'Moved to Room 304.', bySara: false),
      make('u5', 'Assignment 03', 'Database Systems', UpdateType.assignment,
          at(6, 23, 59),
          source: 'Google Classroom'),
      make('u6', 'Revision quiz', 'Linear Algebra', UpdateType.quiz,
          at(8, 11, 0)),
      make('u7', 'Proposal presentation', 'Mobile App Development',
          UpdateType.presentation, at(10, 12, 0),
          bySara: false),
    ];
  }
}
