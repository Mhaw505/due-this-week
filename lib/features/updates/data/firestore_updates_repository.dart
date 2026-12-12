import 'package:cloud_firestore/cloud_firestore.dart';

import '../domain/class_update.dart';
import '../domain/updates_repository.dart';
import 'update_mapper.dart';

/// Firestore version of [UpdatesRepository].
///
/// updates/{id}   one document per update
/// class/info     field `subjects` (list of text), field `code` (class code)
class FirestoreUpdatesRepository implements UpdatesRepository {
  FirestoreUpdatesRepository({FirebaseFirestore? firestore})
      : _db = firestore ?? FirebaseFirestore.instance;

  final FirebaseFirestore _db;

  static const _fallbackSubjects = ['Other'];

  CollectionReference<Map<String, dynamic>> get _updates =>
      _db.collection('updates');

  @override
  Stream<List<ClassUpdate>> watchUpdates() {
    return _updates.orderBy('dueDate').snapshots().map(
          (snapshot) => snapshot.docs
              .map(UpdateMapper.fromDoc)
              .whereType<ClassUpdate>()
              .toList(),
        );
  }

  @override
  Future<List<String>> getSubjects() async {
    final snapshot = await _db.collection('class').doc('info').get();
    final raw = snapshot.data()?['subjects'];
    if (raw is List) {
      final subjects = raw.whereType<String>().toList();
      if (subjects.isNotEmpty) return subjects;
    }
    return List<String>.of(_fallbackSubjects);
  }

  /// The document id is the update id, so "Undo delete" restores
  /// the same update with the same id.
  @override
  Future<void> saveUpdate(ClassUpdate update) {
    return _updates.doc(update.id).set(UpdateMapper.toMap(update));
  }

  @override
  Future<void> deleteUpdate(String id) => _updates.doc(id).delete();
}
