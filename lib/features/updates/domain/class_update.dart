enum UpdateType {
  quiz('Quiz'),
  assignment('Assignment'),
  presentation('Presentation'),
  notice('Notice');

  const UpdateType(this.label);

  final String label;
}

/// One class update (a quiz, assignment, presentation or notice).
class ClassUpdate {
  const ClassUpdate({
    required this.id,
    required this.title,
    required this.subject,
    required this.type,
    required this.dueDate,
    required this.addedByUid,
    required this.addedByName,
    required this.createdAt,
    this.details,
    this.source,
  });

  final String id;
  final String title;
  final String subject;
  final UpdateType type;
  final DateTime dueDate; // one real date and time; labels are worked out in code
  final String? details;
  final String? source;
  final String addedByUid;
  final String addedByName;
  final DateTime createdAt;
}
