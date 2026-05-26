import 'package:btth1/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:btth1/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:btth1/features/auth/domain/repositories/auth_repository.dart';
import 'package:btth1/features/auth/domain/usecases/login_user.dart';
import 'package:btth1/features/auth/domain/usecases/register_user.dart';
import 'package:btth1/features/auth/domain/usecases/request_password_reset.dart';
import 'package:btth1/features/auth/domain/usecases/resend_password_reset_email.dart';
import 'package:btth1/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:btth1/features/home/data/repositories/home_repository_impl.dart';
import 'package:btth1/features/home/domain/entities/home_user.dart';
import 'package:btth1/features/home/domain/repositories/home_repository.dart';
import 'package:btth1/features/home/presentation/bloc/home_bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';

final class InjectionContainer {
  InjectionContainer._();

  static final InjectionContainer instance = InjectionContainer._();

  bool _isInitialized = false;

  late final FirebaseAuth firebaseAuth;
  late final AuthRemoteDataSource authRemoteDataSource;
  late final AuthRepository authRepository;
  late final LoginUser loginUser;
  late final RegisterUser registerUser;
  late final RequestPasswordReset requestPasswordReset;
  late final ResendPasswordResetEmail resendPasswordResetEmail;
  late final AuthBloc authBloc;
  late final HomeRepository homeRepository;

  void init() {
    if (_isInitialized) return;

    firebaseAuth = FirebaseAuth.instance;
    authRemoteDataSource = AuthRemoteDataSourceImpl(firebaseAuth);
    authRepository = AuthRepositoryImpl(authRemoteDataSource);
    loginUser = LoginUser(authRepository);
    registerUser = RegisterUser(authRepository);
    requestPasswordReset = RequestPasswordReset(authRepository);
    resendPasswordResetEmail = ResendPasswordResetEmail(authRepository);
    authBloc = AuthBloc(
      loginUser: loginUser,
      registerUser: registerUser,
      requestPasswordReset: requestPasswordReset,
    );

    homeRepository = HomeRepositoryImpl(
      () {
        final user = firebaseAuth.currentUser;
        if (user == null) return null;
        return HomeUser(email: user.email ?? '', displayName: user.displayName);
      },
      () => firebaseAuth.signOut(),
    );

    _isInitialized = true;
  }
}

void initInjection() => InjectionContainer.instance.init();
