import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../domain/app_user.dart';
import '../domain/auth_repository.dart';

/// Firebase Authentication version of [AuthRepository].
/// The class code is checked against the document `class/info` (field `code`).
class FirebaseAuthRepository implements AuthRepository {
  FirebaseAuthRepository({FirebaseAuth? auth, FirebaseFirestore? firestore})
      : _auth = auth ?? FirebaseAuth.instance,
        _db = firestore ?? FirebaseFirestore.instance;

  final FirebaseAuth _auth;
  final FirebaseFirestore _db;

  static AppUser? _toAppUser(User? user) {
    if (user == null) return null;
    final name = user.displayName?.trim() ?? '';
    final emailName = (user.email ?? 'Student').split('@').first;
    return AppUser(uid: user.uid, name: name.isEmpty ? emailName : name);
  }

  @override
  AppUser? get currentUser => _toAppUser(_auth.currentUser);

  @override
  Stream<AppUser?> userChanges() => _auth.userChanges().map(_toAppUser);

  @override
  Future<AppUser> signUp({
    required String name,
    required String email,
    required String password,
    required String classCode,
  }) async {
    try {
      final credential = await _auth.createUserWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );
      final user = credential.user!;

      // The class code can only be read once signed in, so check it now.
      // A wrong code removes the account that was just created.
      final codeIsValid = await _classCodeMatches(classCode);
      if (!codeIsValid) {
        await user.delete();
        throw const AuthFailure('That class code is not correct.');
      }

      await user.updateDisplayName(name.trim());
      await user.reload();
      return _toAppUser(_auth.currentUser)!;
    } on FirebaseAuthException catch (error) {
      throw AuthFailure(_messageFor(error));
    } on FirebaseException {
      // Firestore refused or could not be reached while checking the code.
      await _auth.currentUser?.delete().catchError((_) {});
      throw const AuthFailure('Could not check the class code. Try again.');
    }
  }

  @override
  Future<AppUser> signIn({
    required String email,
    required String password,
  }) async {
    try {
      final credential = await _auth.signInWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );
      return _toAppUser(credential.user)!;
    } on FirebaseAuthException catch (error) {
      throw AuthFailure(_messageFor(error));
    }
  }

  @override
  Future<void> signOut() => _auth.signOut();

  Future<bool> _classCodeMatches(String entered) async {
    final snapshot = await _db.collection('class').doc('info').get();
    final expected = (snapshot.data()?['code'] as String?)?.trim().toLowerCase();
    if (expected == null || expected.isEmpty) return false;
    return entered.trim().toLowerCase() == expected;
  }

  static String _messageFor(FirebaseAuthException error) {
    switch (error.code) {
      case 'email-already-in-use':
        return 'An account with this email already exists.';
      case 'invalid-email':
        return 'That email address is not valid.';
      case 'weak-password':
        return 'Choose a stronger password (at least 6 characters).';
      case 'user-not-found':
      case 'wrong-password':
      case 'invalid-credential':
        return 'Email or password is incorrect.';
      case 'user-disabled':
        return 'This account has been disabled.';
      case 'too-many-requests':
        return 'Too many attempts. Please wait a bit and try again.';
      case 'network-request-failed':
        return 'No internet connection. Check it and try again.';
      default:
        return 'Something went wrong. Please try again.';
    }
  }
}
