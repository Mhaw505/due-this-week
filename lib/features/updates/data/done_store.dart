import 'package:shared_preferences/shared_preferences.dart';

/// Remembers, on this device only, which updates the student marked as done.
/// Nothing here is shared with classmates.
class DoneStore {
  static const _key = 'done_update_ids';

  Future<Set<String>> load() async {
    final prefs = await SharedPreferences.getInstance();
    return (prefs.getStringList(_key) ?? const <String>[]).toSet();
  }

  Future<void> save(Set<String> ids) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_key, ids.toList());
  }
}
