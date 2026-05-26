import 'package:btth1/core/usecases/usecase.dart';
import 'package:btth1/features/auth/domain/entities/sign_up_request.dart';
import 'package:btth1/features/auth/domain/entities/user_entity.dart';
import 'package:btth1/features/auth/domain/repositories/auth_repository.dart';

class RegisterUser implements UseCase<UserEntity, SignUpRequest> {
  RegisterUser(this._repository);

  final AuthRepository _repository;

  @override
  Future<UserEntity> call(SignUpRequest params) => _repository.register(params);
}
