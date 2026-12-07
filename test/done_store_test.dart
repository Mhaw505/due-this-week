import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:due_this_week/features/updates/data/done_store.dart';

void main() {
  test('saves and loads the done ids', () async {
    SharedPreferences.setMockInitialValues({});
    final store = DoneStore();

    expect(await store.load(), isEmpty);

    await store.save({'a', 'b'});
    expect(await store.load(), {'a', 'b'});
  });
}
