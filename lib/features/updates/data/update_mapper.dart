import 'package:cloud_firestore/cloud_firestore.dart';

import '../domain/class_update.dart';

/// Converts between [ClassUpdate] and a Firestore document.
class UpdateMapper {
  UpdateMapper._();

  /// Returns null when a document is damaged, so one bad document
  /// cannot break the whole planner.
  static ClassUpdate? fromDoc(DocumentSnapshot<Map<String, dynamic>> doc) {
    final data = doc.data();
    if (data == null) return null;
    try {
      return ClassUpdate(
        id: doc.id,
        title: data['title'] as String,
        subject: data['subject'] as String,
        type: UpdateType.values.byName(data['type'] as String),
        dueDate: (data['dueDate'] as Timestamp).toDate(),
        details: data['details'] as String?,
        source: data['source'] as String?,
        addedByUid: data['addedByUid'] as String,
        addedByName: data['addedByName'] as String,
        createdAt: (data['createdAt'] as Timestamp).toDate(),
      );
    } catch (_) {
      return null;
    }
  }

  static Map<String, dynamic> toMap(ClassUpdate update) {
    return {
      'title': update.title,
      'subject': update.subject,
      'type': update.type.name,
      'dueDate': Timestamp.fromDate(update.dueDate),
      if (update.details != null) 'details': update.details,
      if (update.source != null) 'source': update.source,
      'addedByUid': update.addedByUid,
      'addedByName': update.addedByName,
      'createdAt': Timestamp.fromDate(update.createdAt),
    };
  }
}
