import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/done_store.dart';

final doneStoreProvider = Provider<DoneStore>((ref) => DoneStore());

/// Ids of updates marked as done on this device.
class DoneIdsNotifier extends Notifier<Set<String>> {
  @override
  Set<String> build() {
    _load();
    return <String>{};
  }

  Future<void> _load() async {
    try {
      state = await ref.read(doneStoreProvider).load();
    } catch (error) {
      // Storage not available: start with nothing marked.
    }
  }

  Future<void> toggle(String id) async {
    final next = {...state};
    if (!next.remove(id)) next.add(id);
    state = next;
    try {
      await ref.read(doneStoreProvider).save(next);
    } catch (error) {
      // The mark still works until the app closes.
    }
  }
}

final doneIdsProvider =
    NotifierProvider<DoneIdsNotifier, Set<String>>(DoneIdsNotifier.new);
