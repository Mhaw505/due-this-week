import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../domain/app_user.dart';

/// Who is using the app. null means guest.
class SessionNotifier extends Notifier<AppUser?> {
  @override
  AppUser? build() => null;

  /// Demo sign-in. Phase 2.5 replaces this with Firebase Authentication.
  /// The demo student owns the sample updates added by "Sara Ahmed".
  void signInDemo({String? name}) {
    final cleaned = name?.trim() ?? '';
    state = AppUser(
      uid: 'demo-sara',
      name: cleaned.isEmpty ? 'Sara Ahmed' : cleaned,
    );
  }

  void signOut() => state = null;
}

final sessionProvider =
    NotifierProvider<SessionNotifier, AppUser?>(SessionNotifier.new);
