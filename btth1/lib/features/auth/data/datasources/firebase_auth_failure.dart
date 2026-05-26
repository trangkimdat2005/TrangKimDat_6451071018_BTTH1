import 'package:btth1/core/error/failures.dart';

/// Auth-specific failure types that wrap Firebase exceptions.
class FirebaseAuthFailure extends Failure {
  const FirebaseAuthFailure(super.message);

  factory FirebaseAuthFailure.fromCode(String code) {
    return switch (code) {
      'user-not-found' =>
        const FirebaseAuthFailure('No account found with this email.'),
      'wrong-password' ||
      'invalid-credential' =>
        const FirebaseAuthFailure('Incorrect password. Please try again.'),
      'email-already-in-use' =>
        const FirebaseAuthFailure(
            'This email is already registered. Try signing in.'),
      'invalid-email' =>
        const FirebaseAuthFailure('The email address is not valid.'),
      'weak-password' ||
      'weak-password: Password should be at least 6 characters' =>
        const FirebaseAuthFailure(
            'Password must be at least 6 characters.'),
      'user-disabled' =>
        const FirebaseAuthFailure('This account has been disabled.'),
      'too-many-requests' =>
        const FirebaseAuthFailure(
            'Too many attempts. Please wait and try again later.'),
      'operation-not-allowed' =>
        const FirebaseAuthFailure(
            'This sign-in method is not enabled. Contact support.'),
      'network-request-failed' =>
        const FirebaseAuthFailure('Network error. Check your connection.'),
      'invalid-verification-code' =>
        const FirebaseAuthFailure('Invalid verification code.'),
      'invalid-verification-id' =>
        const FirebaseAuthFailure('Invalid verification ID.'),
      'credential-already-in-use' =>
        const FirebaseAuthFailure(
            'This credential is already linked to another account.'),
      _ => FirebaseAuthFailure('Authentication failed: $code'),
    };
  }
}
