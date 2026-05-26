import 'package:btth1/features/auth/data/datasources/firebase_auth_failure.dart';
import 'package:btth1/features/auth/domain/entities/login_credentials.dart';
import 'package:btth1/features/auth/domain/entities/password_reset_request.dart';
import 'package:btth1/features/auth/domain/entities/sign_up_request.dart';
import 'package:btth1/features/auth/domain/entities/user_entity.dart';
import 'package:firebase_auth/firebase_auth.dart';

abstract class AuthRemoteDataSource {
  Future<UserEntity> login(LoginCredentials credentials);
  Future<UserEntity> register(SignUpRequest request);
  Future<void> requestPasswordReset(PasswordResetRequest request);
  Future<void> resendPasswordResetEmail(String email);
  Stream<UserEntity?> get authStateChanges;
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  AuthRemoteDataSourceImpl(this._firebaseAuth);

  final FirebaseAuth _firebaseAuth;

  UserEntity _mapFirebaseUser(User user) {
    return UserEntity(
      uid: user.uid,
      email: user.email ?? '',
      displayName: user.displayName,
      photoUrl: user.photoURL,
    );
  }

  @override
  Future<UserEntity> login(LoginCredentials credentials) async {
    try {
      final credential = await _firebaseAuth.signInWithEmailAndPassword(
        email: credentials.email.trim(),
        password: credentials.password,
      );
      if (credential.user == null) {
        throw FirebaseAuthFailure('Login failed: no user returned.');
      }
      return _mapFirebaseUser(credential.user!);
    } on FirebaseAuthException catch (e) {
      throw FirebaseAuthFailure.fromCode(e.code);
    }
  }

  @override
  Future<UserEntity> register(SignUpRequest request) async {
    try {
      final credential =
          await _firebaseAuth.createUserWithEmailAndPassword(
        email: request.email.trim(),
        password: request.password,
      );
      if (credential.user == null) {
        throw FirebaseAuthFailure('Registration failed: no user returned.');
      }

      await credential.user!.updateDisplayName(request.fullName);

      return _mapFirebaseUser(credential.user!);
    } on FirebaseAuthException catch (e) {
      throw FirebaseAuthFailure.fromCode(e.code);
    }
  }

  @override
  Future<void> requestPasswordReset(PasswordResetRequest request) async {
    try {
      await _firebaseAuth.sendPasswordResetEmail(email: request.email.trim());
    } on FirebaseAuthException catch (e) {
      throw FirebaseAuthFailure.fromCode(e.code);
    }
  }

  @override
  Future<void> resendPasswordResetEmail(String email) async {
    try {
      await _firebaseAuth.sendPasswordResetEmail(email: email.trim());
    } on FirebaseAuthException catch (e) {
      throw FirebaseAuthFailure.fromCode(e.code);
    }
  }

  @override
  Stream<UserEntity?> get authStateChanges {
    return _firebaseAuth.authStateChanges().map((user) {
      if (user == null) return null;
      return _mapFirebaseUser(user);
    });
  }
}
