import 'class_update.dart';

/// What the screens need from the data layer.
/// Phase 2.5 adds a Firestore implementation of this same contract.
abstract class UpdatesRepository {
  /// Every update for the class. Emits again whenever the data changes.
  Stream<List<ClassUpdate>> watchUpdates();

  /// The class's subject list.
  Future<List<String>> getSubjects();
}
