import 'package:btth1/features/auth/domain/entities/login_credentials.dart';
import 'package:btth1/features/auth/domain/entities/password_reset_request.dart';
import 'package:btth1/features/auth/domain/entities/sign_up_request.dart';

/// Auth operations contract — implemented in the data layer.
abstract class AuthRepository {
  Future<void> login(LoginCredentials credentials);
  Future<void> register(SignUpRequest request);
  Future<void> requestPasswordReset(PasswordResetRequest request);
  Future<void> resendPasswordResetEmail(String email);
}
