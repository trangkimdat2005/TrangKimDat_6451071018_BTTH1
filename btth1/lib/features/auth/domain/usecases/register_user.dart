import 'package:btth1/core/usecases/usecase.dart';
import 'package:btth1/features/auth/domain/entities/sign_up_request.dart';
import 'package:btth1/features/auth/domain/repositories/auth_repository.dart';

class RegisterUser implements UseCase<void, SignUpRequest> {
  RegisterUser(this._repository);

  final AuthRepository _repository;

  @override
  Future<void> call(SignUpRequest params) => _repository.register(params);
}
