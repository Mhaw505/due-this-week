import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/firebase_auth_repository.dart';
import '../domain/app_user.dart';
import '../domain/auth_repository.dart';

final authRepositoryProvider =
    Provider<AuthRepository>((ref) => FirebaseAuthRepository());

/// Who is using the app. null means guest.
/// Follows Firebase Authentication, so the student stays signed in
/// when the app is closed and opened again.
class SessionNotifier extends Notifier<AppUser?> {
  @override
  AppUser? build() {
    final repository = ref.watch(authRepositoryProvider);
    final subscription = repository.userChanges().listen((user) => state = user);
    ref.onDispose(subscription.cancel);
    return repository.currentUser;
  }

  Future<void> signUp({
    required String name,
    required String email,
    required String password,
    required String classCode,
  }) async {
    state = await ref.read(authRepositoryProvider).signUp(
          name: name,
          email: email,
          password: password,
          classCode: classCode,
        );
  }

  Future<void> signIn({required String email, required String password}) async {
    state = await ref
        .read(authRepositoryProvider)
        .signIn(email: email, password: password);
  }

  Future<void> signOut() => ref.read(authRepositoryProvider).signOut();
}

final sessionProvider =
    NotifierProvider<SessionNotifier, AppUser?>(SessionNotifier.new);
