import 'package:btth1/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:btth1/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:btth1/features/auth/domain/repositories/auth_repository.dart';
import 'package:btth1/features/auth/domain/usecases/login_user.dart';
import 'package:btth1/features/auth/domain/usecases/register_user.dart';
import 'package:btth1/features/auth/domain/usecases/request_password_reset.dart';
import 'package:btth1/features/auth/domain/usecases/resend_password_reset_email.dart';

/// Simple service locator for dependency injection.
final class InjectionContainer {
  InjectionContainer._();

  static final InjectionContainer instance = InjectionContainer._();

  bool _isInitialized = false;

  late final AuthRemoteDataSource authRemoteDataSource;
  late final AuthRepository authRepository;
  late final LoginUser loginUser;
  late final RegisterUser registerUser;
  late final RequestPasswordReset requestPasswordReset;
  late final ResendPasswordResetEmail resendPasswordResetEmail;

  void init() {
    if (_isInitialized) return;

    authRemoteDataSource = const AuthRemoteDataSourceImpl();
    authRepository = AuthRepositoryImpl(authRemoteDataSource);
    loginUser = LoginUser(authRepository);
    registerUser = RegisterUser(authRepository);
    requestPasswordReset = RequestPasswordReset(authRepository);
    resendPasswordResetEmail = ResendPasswordResetEmail(authRepository);

    _isInitialized = true;
  }
}

void initInjection() => InjectionContainer.instance.init();
