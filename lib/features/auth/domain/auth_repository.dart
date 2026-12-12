import 'app_user.dart';

/// A sign-in or sign-up problem with a message that is safe to show the student.
class AuthFailure implements Exception {
  const AuthFailure(this.message);

  final String message;

  @override
  String toString() => message;
}

/// What the screens need from the sign-in system.
/// The Firebase version lives in the data layer.
abstract class AuthRepository {
  /// The signed-in student right now, or null for a guest.
  AppUser? get currentUser;

  /// Emits whenever the student signs in, signs out or changes their name.
  Stream<AppUser?> userChanges();

  Future<AppUser> signUp({
    required String name,
    required String email,
    required String password,
    required String classCode,
  });

  Future<AppUser> signIn({required String email, required String password});

  Future<void> signOut();
}
