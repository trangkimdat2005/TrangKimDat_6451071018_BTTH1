import 'package:btth1/features/auth/domain/entities/login_credentials.dart';
import 'package:btth1/features/auth/domain/entities/password_reset_request.dart';
import 'package:btth1/features/auth/domain/entities/sign_up_request.dart';

/// Remote auth API contract.
abstract class AuthRemoteDataSource {
  Future<void> login(LoginCredentials credentials);
  Future<void> register(SignUpRequest request);
  Future<void> requestPasswordReset(PasswordResetRequest request);
  Future<void> resendPasswordResetEmail(String email);
}

/// Stub implementation — replace with real HTTP client later.
class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  const AuthRemoteDataSourceImpl();

  @override
  Future<void> login(LoginCredentials credentials) async {
    await Future<void>.delayed(const Duration(milliseconds: 300));
  }

  @override
  Future<void> register(SignUpRequest request) async {
    await Future<void>.delayed(const Duration(milliseconds: 300));
  }

  @override
  Future<void> requestPasswordReset(PasswordResetRequest request) async {
    await Future<void>.delayed(const Duration(milliseconds: 300));
  }

  @override
  Future<void> resendPasswordResetEmail(String email) async {
    await Future<void>.delayed(const Duration(milliseconds: 300));
  }
}
