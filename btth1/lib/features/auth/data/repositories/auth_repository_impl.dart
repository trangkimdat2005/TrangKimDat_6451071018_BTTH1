import 'package:btth1/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:btth1/features/auth/domain/entities/login_credentials.dart';
import 'package:btth1/features/auth/domain/entities/password_reset_request.dart';
import 'package:btth1/features/auth/domain/entities/sign_up_request.dart';
import 'package:btth1/features/auth/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  AuthRepositoryImpl(this._remoteDataSource);

  final AuthRemoteDataSource _remoteDataSource;

  @override
  Future<void> login(LoginCredentials credentials) =>
      _remoteDataSource.login(credentials);

  @override
  Future<void> register(SignUpRequest request) =>
      _remoteDataSource.register(request);

  @override
  Future<void> requestPasswordReset(PasswordResetRequest request) =>
      _remoteDataSource.requestPasswordReset(request);

  @override
  Future<void> resendPasswordResetEmail(String email) =>
      _remoteDataSource.resendPasswordResetEmail(email);
}
