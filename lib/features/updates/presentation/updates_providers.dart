import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/utils/date_helpers.dart';
import '../../auth/presentation/session_provider.dart';
import '../data/fake_updates_repository.dart';
import '../data/firestore_updates_repository.dart';
import '../domain/class_update.dart';
import '../domain/update_filters.dart';
import '../domain/updates_repository.dart';

/// Guests see the demo data. Signed-in students see the real class data
/// from Firestore.
final updatesRepositoryProvider = Provider<UpdatesRepository>((ref) {
  final user = ref.watch(sessionProvider);
  if (user == null) {
    final repository = FakeUpdatesRepository(scenario: FakeScenario.normal);
    ref.onDispose(repository.dispose);
    return repository;
  }
  return FirestoreUpdatesRepository();
});

final updatesStreamProvider = StreamProvider<List<ClassUpdate>>(
  (ref) => ref.watch(updatesRepositoryProvider).watchUpdates(),
);

final subjectsProvider = FutureProvider<List<String>>(
  (ref) => ref.watch(updatesRepositoryProvider).getSubjects(),
);

class SelectedWeekNotifier extends Notifier<DateTime> {
  @override
  DateTime build() => DateHelpers.startOfWeek(DateTime.now());

  void previous() => state = DateHelpers.addDays(state, -7);
  void next() => state = DateHelpers.addDays(state, 7);
  void today() => state = DateHelpers.startOfWeek(DateTime.now());
}

class TypeFilterNotifier extends Notifier<UpdateType?> {
  @override
  UpdateType? build() => null;

  void select(UpdateType? type) => state = type;
}

class SubjectFilterNotifier extends Notifier<String?> {
  @override
  String? build() => null;

  void select(String? subject) => state = subject;
}

final selectedWeekProvider =
    NotifierProvider<SelectedWeekNotifier, DateTime>(SelectedWeekNotifier.new);

final typeFilterProvider =
    NotifierProvider<TypeFilterNotifier, UpdateType?>(TypeFilterNotifier.new);

final subjectFilterProvider =
    NotifierProvider<SubjectFilterNotifier, String?>(SubjectFilterNotifier.new);

/// Updates for the selected week, after the type and subject filters.
final weekUpdatesProvider = Provider<AsyncValue<List<ClassUpdate>>>((ref) {
  final all = ref.watch(updatesStreamProvider);
  final weekStart = ref.watch(selectedWeekProvider);
  final type = ref.watch(typeFilterProvider);
  final subject = ref.watch(subjectFilterProvider);

  return all.whenData(
    (list) => UpdateFilters.forWeek(
      list,
      weekStart: weekStart,
      type: type,
      subject: subject,
    ),
  );
});
