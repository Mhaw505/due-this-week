import 'package:flutter_test/flutter_test.dart';

import 'package:due_this_week/features/updates/data/fake_updates_repository.dart';
import 'package:due_this_week/features/updates/domain/class_update.dart';

void main() {
  final repository = FakeUpdatesRepository(now: DateTime(2026, 12, 5));

  ClassUpdate newUpdate(String id) => ClassUpdate(
        id: id,
        title: 'New update',
        subject: 'Other',
        type: UpdateType.notice,
        dueDate: DateTime(2026, 12, 2, 9),
        addedByUid: 'demo-sara',
        addedByName: 'Sara Ahmed',
        createdAt: DateTime(2026, 12, 1),
      );

  test('saveUpdate adds an update and deleteUpdate removes it', () async {
    final before = (await repository.watchUpdates().first).length;

    await repository.saveUpdate(newUpdate('test-1'));
    final afterAdd = await repository.watchUpdates().first;
    expect(afterAdd.length, before + 1);

    await repository.deleteUpdate('test-1');
    final afterDelete = await repository.watchUpdates().first;
    expect(afterDelete.length, before);
  });

  test('saveUpdate with an existing id replaces that update', () async {
    await repository.saveUpdate(newUpdate('test-2'));
    await repository.saveUpdate(
      ClassUpdate(
        id: 'test-2',
        title: 'Changed title',
        subject: 'Other',
        type: UpdateType.notice,
        dueDate: DateTime(2026, 12, 2, 9),
        addedByUid: 'demo-sara',
        addedByName: 'Sara Ahmed',
        createdAt: DateTime(2026, 12, 1),
      ),
    );

    final all = await repository.watchUpdates().first;
    final matches = all.where((u) => u.id == 'test-2').toList();
    expect(matches.length, 1);
    expect(matches.first.title, 'Changed title');
  });
}
