import 'package:btth1/features/auth/domain/entities/login_credentials.dart';
import 'package:btth1/features/auth/domain/entities/password_reset_request.dart';
import 'package:btth1/features/auth/domain/entities/sign_up_request.dart';
import 'package:btth1/features/auth/domain/entities/user_entity.dart';

abstract class AuthRepository {
  Future<UserEntity> login(LoginCredentials credentials);
  Future<UserEntity> register(SignUpRequest request);
  Future<void> requestPasswordReset(PasswordResetRequest request);
  Future<void> resendPasswordResetEmail(String email);
  Stream<UserEntity?> get authStateChanges;
}
