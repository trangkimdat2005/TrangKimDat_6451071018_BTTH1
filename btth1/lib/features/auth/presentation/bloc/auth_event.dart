import 'package:equatable/equatable.dart';
import 'package:btth1/features/auth/domain/entities/login_credentials.dart';
import 'package:btth1/features/auth/domain/entities/sign_up_request.dart';

abstract class AuthEvent extends Equatable {
  const AuthEvent();

  @override
  List<Object?> get props => [];
}

class AuthLoginRequested extends AuthEvent {
  const AuthLoginRequested(this.credentials);

  final LoginCredentials credentials;

  @override
  List<Object?> get props => [credentials];
}

class AuthRegisterRequested extends AuthEvent {
  const AuthRegisterRequested(this.request);

  final SignUpRequest request;

  @override
  List<Object?> get props => [request];
}

class AuthPasswordResetRequested extends AuthEvent {
  const AuthPasswordResetRequested(this.email);

  final String email;

  @override
  List<Object?> get props => [email];
}

class AuthLogoutRequested extends AuthEvent {
  const AuthLogoutRequested();
}

class AuthCheckRequested extends AuthEvent {
  const AuthCheckRequested();
}
