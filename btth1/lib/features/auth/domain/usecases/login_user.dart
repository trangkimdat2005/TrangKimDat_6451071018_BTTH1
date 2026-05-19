import 'package:btth1/core/usecases/usecase.dart';
import 'package:btth1/features/auth/domain/entities/login_credentials.dart';
import 'package:btth1/features/auth/domain/repositories/auth_repository.dart';

class LoginUser implements UseCase<void, LoginCredentials> {
  LoginUser(this._repository);

  final AuthRepository _repository;

  @override
  Future<void> call(LoginCredentials params) => _repository.login(params);
}
